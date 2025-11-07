import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../data/models/models.dart';
import '../../../core/utils/utils.dart';
import '../../../repositories/repositories.dart';
import 'auth_state.dart';

part 'auth_provider.g.dart';

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
  );
});

@Riverpod(keepAlive: true)
class AuthNotifier extends _$AuthNotifier {
  late FlutterSecureStorage _secureStorage;
  late AuthRepository _authRepo;
  late UserRepository _userRepo;
  bool _isRefreshingToken = false;

  @override
  AuthState build() {
    _secureStorage = ref.read(secureStorageProvider);
    _authRepo = ref.read(authRepositoryProvider);
    _userRepo = ref.read(userRepositoryProvider);

    // Start with initializing state
    final initialState = const AuthState(isInitializing: true);

    // Initialize asynchronously without blocking build
    Future.microtask(() => _initialize());

    return initialState;
  }

  Future<void> _initialize() async {
    try {
      await Future.wait([
        _checkInternetConnection(),
        _loadStoredTokens(),
      ]);
    } catch (error) {
      logger.e('Auth initialization failed: $error');
    } finally {
      state = state.copyWith(isInitializing: false);
    }
  }

  Future<void> _checkInternetConnection() async {
    try {
      final result = await InternetAddress.lookup('google.com').timeout(
        const Duration(seconds: 5),
      );
      state = state.copyWith(
          hasInternet: result.isNotEmpty && result[0].rawAddress.isNotEmpty);
    } catch (_) {
      state = state.copyWith(hasInternet: false);
    }
  }

  Future<void> _loadStoredTokens() async {
    try {
      final accessToken = await _secureStorage.read(key: 'accessToken');
      final refreshToken = await _secureStorage.read(key: 'refreshToken');
      final sessionId = await _secureStorage.read(key: 'sessionId');

      if (accessToken != null && refreshToken != null) {
        state = state.copyWith(
          accessToken: accessToken,
          refreshToken: refreshToken,
          sessionId: sessionId,
          isAuthenticated: true,
        );
        await _loadUserData();
      } else {
        // No tokens found, user is not authenticated
        state = state.copyWith(
          isAuthenticated: false,
          accessToken: null,
          refreshToken: null,
          sessionId: null,
          isInitializing: false,
        );
      }
    } catch (error) {
      logger.e('Error loading stored tokens: $error');
      await _clearStoredTokens();
      state = state.copyWith(
        isAuthenticated: false,
        accessToken: null,
        refreshToken: null,
        sessionId: null,
        isInitializing: false,
      );
    }
  }

  Future<void> _saveTokensAndSession({
    required String accessToken,
    required String refreshToken,
    required String sessionId,
  }) async {
    await Future.wait([
      _secureStorage.write(key: 'accessToken', value: accessToken),
      _secureStorage.write(key: 'refreshToken', value: refreshToken),
      _secureStorage.write(key: 'sessionId', value: sessionId),
    ]);
  }

  Future<void> _clearStoredTokens() async {
    await Future.wait([
      _secureStorage.delete(key: 'accessToken'),
      _secureStorage.delete(key: 'refreshToken'),
      _secureStorage.delete(key: 'sessionId'),
    ]);
  }

  Future<void> login({
    required String email,
    required String password,
    required List<String> deviceTokens,
  }) async {
    if (!state.hasInternet) {
      state = state.copyWith(error: 'No internet connection');
      return;
    }

    state = state.copyWith(isLoading: true, error: null);

    try {
      // Step 1: Login API call
      final request = LoginRequest(
          email: email, password: password, deviceTokens: deviceTokens);
      final loginResponse = await _authRepo.login(request);

      // CRITICAL FIX: Store tokens FIRST before making any authenticated requests
      await _saveTokensAndSession(
        accessToken: loginResponse.data.tokens.accessToken,
        refreshToken: loginResponse.data.tokens.refreshToken,
        sessionId: loginResponse.data.sessionId,
      );

      // CRITICAL FIX: Update auth state IMMEDIATELY with tokens
      // This ensures AuthInterceptor has the latest tokens for subsequent requests
      state = state.copyWith(
        accessToken: loginResponse.data.tokens.accessToken,
        refreshToken: loginResponse.data.tokens.refreshToken,
        sessionId: loginResponse.data.sessionId,
      );

      // Step 2: Get complete user profile (AuthInterceptor will now have fresh tokens)
      final user = await _userRepo.getCurrentUser(forceRefresh: true);

      // Only mark as authenticated after both calls succeed
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        user: user,
        error: null,
      );

      logger.i('✅ Login completed successfully for user: ${user.id}');
    } on APIErrorResponse catch (e) {
      // Clear any partial data on failure
      await _clearStoredTokens();
      state = state.copyWith(
        isLoading: false,
        error: e.message,
        isAuthenticated: false,
        user: null,
        accessToken: null,
        refreshToken: null,
        sessionId: null,
      );
    } catch (e) {
      // Clear any partial data on failure
      await _clearStoredTokens();
      logger.e('Login failed: $e');
      state = state.copyWith(
        isLoading: false,
        error: 'Login failed: ${e.toString()}',
        isAuthenticated: false,
        user: null,
        accessToken: null,
        refreshToken: null,
        sessionId: null,
      );
    }
  }

  Future<void> autoLoginAfterOTP({
    required String email,
    required String password,
    required List<String> deviceTokens,
  }) async {
    await login(email: email, password: password, deviceTokens: deviceTokens);
  }

  Future<bool> refreshToken() async {
    if (_isRefreshingToken) {
      logger.i('⏳ Token refresh already in progress, skipping');
      return false;
    }

    if (state.refreshToken == null || !state.hasInternet) {
      logger.w('❌ Cannot refresh token: no refresh token or no internet');
      await logout();
      return false;
    }

    _isRefreshingToken = true;
    logger.i('🔄 Starting token refresh');

    try {
      final newTokens = await _authRepo.refreshToken(state.refreshToken!);

      // Note: sessionId remains the same during token refresh
      await _saveTokensAndSession(
        accessToken: newTokens.accessToken,
        refreshToken: newTokens.refreshToken,
        sessionId: state.sessionId!, // Keep existing sessionId
      );

      state = state.copyWith(
        accessToken: newTokens.accessToken,
        refreshToken: newTokens.refreshToken,
      );

      logger.i('✅ Token refresh successful');
      return true;
    } on APIErrorResponse catch (e) {
      logger.e('❌ Token refresh failed with API error: ${e.message}');

      if (e.message.toLowerCase().contains('refresh token') ||
          e.statusCode == 401) {
        logger.w('🔐 Refresh token invalid, logging out');
        await logout();
      }
      return false;
    } catch (e) {
      logger.e('❌ Token refresh failed: $e');
      return false;
    } finally {
      _isRefreshingToken = false;
    }
  }

  Future<void> logout() async {
    state = state.copyWith(isLoading: true);

    try {
      await _authRepo.logout();
    } catch (error) {
      logger.e('Logout API error: $error');
    }

    await _clearStoredTokens();

    state = AuthState(
      isInitializing: false,
      isLoading: false,
      isAuthenticated: false,
      hasInternet: state.hasInternet,
      user: null,
      accessToken: null,
      refreshToken: null,
      sessionId: null,
      error: null,
    );

    logger.i('✅ User logged out successfully');
  }

  Future<void> _loadUserData() async {
    try {
      final user = await _userRepo.getCurrentUser();
      state = state.copyWith(user: user);
      logger.i('✅ User data loaded successfully: ${user.id}');
    } catch (error) {
      logger.e('Error loading user data: $error');
      state = state.copyWith(user: null);

      if (error is APIErrorResponse && error.statusCode == 401) {
        logger.w('🔐 Authentication failed, logging out');
        await logout();
      }
    }
  }

  Future<void> checkAuthStatus() async {
    state = state.copyWith(isInitializing: true);
    await _initialize();
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  bool get areTokensValid {
    return state.accessToken != null &&
        state.refreshToken != null &&
        state.sessionId != null &&
        state.isAuthenticated;
  }

  void updateUser(User user) {
    state = state.copyWith(user: user);
  }

  // New method to refresh user data
  Future<void> refreshUserData() async {
    try {
      final user = await _userRepo.getCurrentUser(forceRefresh: true);
      state = state.copyWith(user: user);
      logger.i('✅ User data refreshed: ${user.id}');
    } catch (error) {
      logger.e('Error refreshing user data: $error');
    }
  }
}
