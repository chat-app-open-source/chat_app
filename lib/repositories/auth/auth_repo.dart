import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_client.dart';
import '../../../../core/storage/hive_service.dart';
import '../../../data/models/models.dart';
import '../../config/api_endpoint.dart';
import '../../providers/providers.dart';

part 'auth_repo.g.dart';

abstract class BaseAuthRepository {
  Future<SignupResponse> signUp(SignupRequest request);
  Future<OTPResponse> verifyOTP(OTPRequest request);
  Future<void> resetOTP(ResendOTPRequest request);
  Future<LoginResponse> login(LoginRequest request);
  Future<void> logout();
  Future<LoginTokens> refreshToken(String refreshToken);
  Future<bool> checkEmailExists(String email);
  Future<bool> checkUsernameExists(String username);
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) => AuthRepository(ref);

class AuthRepository implements BaseAuthRepository {
  final Ref _ref;
  final HiveService _hive;

  AuthRepository(this._ref) : _hive = _ref.read(hiveServiceProvider);

  Never _handleError(dynamic error, String operation) {
    if (error is SocketException) throw NetworkError.noInternet();
    if (error is HttpException) throw NetworkError.serverError(error.message);
    if (error is APIErrorResponse) throw error;
    if (error is DioException && error.response != null) {
      final data = error.response!.data;
      if (data is Map<String, dynamic>) {
        throw APIErrorResponse.fromJson(data);
      }
    }
    throw APIErrorResponse(
      status: 'error',
      statusCode: 500,
      message: '$operation failed',
      details: null,
      meta: {},
      timestamp: DateTime.now().toIso8601String(),
    );
  }

  @override
  Future<SignupResponse> signUp(SignupRequest request) async {
    final res = await _ref
        .read(dioClientProvider)
        .dio
        .post(ApiEndpoints.register, data: request.toJson());
    final response = SignupResponse.fromJson(res.data);
    await _cacheUserFromSignup(response, request);
    return response;
  }

  @override
  Future<OTPResponse> verifyOTP(OTPRequest request) async {
    final res = await _ref
        .read(dioClientProvider)
        .dio
        .post(ApiEndpoints.verifyEmail, data: request.toJson());
    return OTPResponse.fromJson(res.data);
  }

  @override
  Future<void> resetOTP(ResendOTPRequest request) async {
    await _ref
        .read(dioClientProvider)
        .dio
        .post(ApiEndpoints.resendOTP, data: request.toJson());
  }

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      final res = await _ref
          .read(dioClientProvider)
          .dio
          .post(ApiEndpoints.login, data: request.toJson());
      final response = LoginResponse.fromJson(res.data);

      // CRITICAL FIX: Only save tokens to secure storage, NOT to Hive
      // Hive might have sync delays, but secure storage is immediate
      await _saveTokensToSecureStorage(
        response.data.tokens,
        response.data.sessionId,
      );

      return response;
    } on SocketException {
      return await _handleOfflineLogin(request);
    } catch (e) {
      _handleError(e, 'Login');
    }
  }

  // Save only tokens and sessionId to secure storage (immediate)
  Future<void> _saveTokensToSecureStorage(
      LoginTokens tokens, String sessionId) async {
    final storage = _ref.read(secureStorageProvider);
    await Future.wait([
      storage.write(key: 'accessToken', value: tokens.accessToken),
      storage.write(key: 'refreshToken', value: tokens.refreshToken),
      storage.write(key: 'sessionId', value: sessionId),
    ]);
  }

  Future<LoginResponse> _handleOfflineLogin(LoginRequest request) async {
    final cached = await _hive.getUserByEmail(request.email);
    if (cached != null) {
      return LoginResponse(
        status: 'success',
        statusCode: 200,
        message: 'Offline login',
        data: LoginResponseData(
          user: LoginUser(
              id: cached.id, email: cached.email, username: cached.username),
          tokens: LoginTokens(accessToken: 'offline', refreshToken: 'offline'),
          sessionId: 'offline',
        ),
        meta: {},
        timestamp: DateTime.now().toIso8601String(),
      );
    }
    throw NetworkError.noInternet();
  }

  @override
  Future<void> logout() async {
    try {
      final auth = _ref.read(authNotifierProvider);
      if (auth.isAuthenticated) {
        await _ref.read(dioClientProvider).dio.post(ApiEndpoints.logout);
      }
    } catch (_) {}
    await _performLocalLogout();
  }

  Future<void> _performLocalLogout() async {
    final storage = _ref.read(secureStorageProvider);
    await Future.wait([
      storage.delete(key: 'accessToken'),
      storage.delete(key: 'refreshToken'),
      storage.delete(key: 'sessionId'),
      _hive.auth.clear(),
      _hive.syncQueue.clear(),
      _ref.read(dioClientProvider).clearCache(),
    ]);
  }

  @override
  Future<LoginTokens> refreshToken(String token) async {
    final res = await _ref
        .read(dioClientProvider)
        .dio
        .post(ApiEndpoints.refreshToken, data: {'refreshToken': token});
    return LoginTokens.fromJson(res.data['data']);
  }

  @override
  Future<bool> checkEmailExists(String email) async {
    final res = await _ref.read(dioClientProvider).dio.post(
        '${ApiEndpoints.baseUrl}/auth/check-email',
        data: {'email': email});
    return res.data['data']['exists'] == true;
  }

  @override
  Future<bool> checkUsernameExists(String username) async {
    final res = await _ref.read(dioClientProvider).dio.post(
        '${ApiEndpoints.baseUrl}/auth/check-username',
        data: {'username': username});
    return res.data['data']['exists'] == true;
  }

  Future<void> _cacheUserFromSignup(
      SignupResponse res, SignupRequest req) async {
    final user = User(
      id: res.data.user.id,
      email: res.data.user.email,
      username: res.data.user.username,
      firstName: req.firstName,
      lastName: req.lastName,
      phoneNumber: req.phoneNumber,
      dateOfBirth: req.dateOfBirth,
      gender: req.gender,
      language: req.language,
      country: req.country,
      lastSeen: DateTime.now(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      privacySettings: const PrivacySettings(),
      notificationSettings: NotificationSettings(),
      securitySettings: const SecuritySettings(),
      encryptionSettings: EncryptionSettings(lastKeyRotation: DateTime.now()),
    );
    await _hive.saveUser(user);
  }
}
