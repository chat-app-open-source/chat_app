import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/models/models.dart';
import '../../core/utils/utils.dart';
import '../../repositories/repositories.dart';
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

  @override
  AuthState build() {
    _secureStorage = ref.read(secureStorageProvider);
    _authRepo = ref.read(authRepositoryProvider);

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
      // If initialization fails, still mark as not initializing
      // to avoid infinite loading
      logger.e('Auth initialization failed: $error');
    } finally {
      // Always set isInitializing to false after initialization attempt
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

      if (accessToken != null && refreshToken != null) {
        state = state.copyWith(
          accessToken: accessToken,
          refreshToken: refreshToken,
          isAuthenticated: true,
        );
        await _loadUserData();
      } else {
        // No tokens found, user is not authenticated
        state = state.copyWith(
          isAuthenticated: false,
          accessToken: null,
          refreshToken: null,
        );
      }
    } catch (error) {
      // If there's an error loading tokens, clear them and set as not authenticated
      logger.e('Error loading stored tokens: $error');
      await _clearStoredTokens();
      state = state.copyWith(
        isAuthenticated: false,
        accessToken: null,
        refreshToken: null,
      );
    }
  }

  Future<void> _saveTokens(String accessToken, String refreshToken) async {
    await Future.wait([
      _secureStorage.write(key: 'accessToken', value: accessToken),
      _secureStorage.write(key: 'refreshToken', value: refreshToken),
    ]);
  }

  Future<void> _clearStoredTokens() async {
    await Future.wait([
      _secureStorage.delete(key: 'accessToken'),
      _secureStorage.delete(key: 'refreshToken'),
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
      final request = LoginRequest(
          email: email, password: password, deviceTokens: deviceTokens);
      final response = await _authRepo.login(request);

      await _saveTokens(
          response.data.tokens.accessToken, response.data.tokens.refreshToken);

      final user = User(
        id: response.data.user.id,
        email: response.data.user.email,
        username: response.data.user.username,
        firstName: '',
        lastName: '',
        lastSeen: DateTime.now(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        privacySettings: PrivacySettings(),
        notificationSettings: NotificationSettings(),
        securitySettings: SecuritySettings(),
        deviceTokens: [],
        credentials: [],
        activeSessions: [],
        encryptionSettings: EncryptionSettings(lastKeyRotation: DateTime.now()),
      );

      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        accessToken: response.data.tokens.accessToken,
        refreshToken: response.data.tokens.refreshToken,
        user: user,
        error: null,
      );
    } on APIErrorResponse catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.message,
        isAuthenticated: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Login failed: $e',
        isAuthenticated: false,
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

  // FIXED: Proper logout with state reset
  Future<void> logout() async {
    // Set loading state
    state = state.copyWith(isLoading: true);

    try {
      await _authRepo.logout();
    } catch (error) {
      logger.e('Logout API error: $error');
      // Continue with local logout even if API fails
    }

    // Always clear local tokens and reset state
    await _clearStoredTokens();

    // FIXED: Reset to proper initial state without isInitializing
    state = AuthState(
      isInitializing: false,
      isLoading: false,
      isAuthenticated: false,
      hasInternet: state.hasInternet,
      user: null,
      accessToken: null,
      refreshToken: null,
      error: null,
    );
  }

  Future<void> refreshToken() async {
    if (state.refreshToken == null || !state.hasInternet) {
      await logout();
      return;
    }
    try {
      final newTokens = await _authRepo.refreshToken(state.refreshToken!);
      await _saveTokens(newTokens.accessToken, newTokens.refreshToken);
      state = state.copyWith(
          accessToken: newTokens.accessToken,
          refreshToken: newTokens.refreshToken);
    } catch (_) {
      await logout();
    }
  }

  Future<void> _loadUserData() async {
    try {
      final user = await _authRepo.getCurrentUser();
      state = state.copyWith(user: user);
    } catch (error) {
      logger.e('Error loading user data: $error');
      await logout();
    }
  }

  // FIXED: Add method to manually check auth status
  Future<void> checkAuthStatus() async {
    state = state.copyWith(isInitializing: true);
    await _initialize();
  }

  // FIXED: Clear error method
  void clearError() {
    state = state.copyWith(error: null);
  }
}
