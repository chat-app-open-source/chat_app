import 'dart:io';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/utils/utils.dart';
import '../../data/models/models.dart';

part 'auth_repo.g.dart';

abstract class BaseAuthRepository {
  Future<SignupResponse> signUp(SignupRequest request);
  Future<OTPResponse> verifyOTP(OTPRequest request);
  Future<void> resetOTP(ResendOTPRequest request);
  Future<LoginResponse> login(LoginRequest request);
  Future<void> logout();
  Future<LoginTokens> refreshToken(String refreshToken);
  Future<User> getCurrentUser();
  Future<bool> checkEmailExists(String email);
  Future<bool> checkUsernameExists(String username);
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  return AuthRepository();
}

class AuthRepository implements BaseAuthRepository {
  // Mock data storage
  final Map<String, dynamic> _mockUsers = {};
  final Map<String, String> _mockOTPs = {};

  // Helper method to handle different types of errors
  Never _handleError(dynamic error, String operation) {
    if (error is SocketException) {
      throw NetworkError.noInternet();
    } else if (error is HttpException) {
      throw NetworkError.serverError('HTTP error: ${error.message}');
    } else if (error is APIErrorResponse) {
      throw error;
    } else {
      throw APIErrorResponse(
        status: 'error',
        statusCode: 500,
        message: '$operation failed: ${error.toString()}',
        details: null,
        meta: {},
        timestamp: DateTime.now().toIso8601String(),
      );
    }
  }

  @override
  Future<SignupResponse> signUp(SignupRequest request) async {
    try {
      await Future.delayed(const Duration(seconds: 2));

      // Mock validation - check if email already exists
      if (_mockUsers.containsKey(request.email)) {
        throw APIErrorResponse(
          status: 'error',
          statusCode: 400,
          message: 'Email already exists',
          details: null,
          meta: {},
          timestamp: DateTime.now().toIso8601String(),
        );
      }

      // Mock validation - check if username already exists
      final existingUser = _mockUsers.values.firstWhere(
        (user) => user['username'] == request.username,
        orElse: () => null,
      );
      if (existingUser != null) {
        throw APIErrorResponse(
          status: 'error',
          statusCode: 400,
          message: 'Username already exists',
          details: null,
          meta: {},
          timestamp: DateTime.now().toIso8601String(),
        );
      }

      // Generate mock user ID
      final userId = _generateMockId();

      // Store mock user data
      _mockUsers[request.email] = {
        'id': userId,
        'email': request.email,
        'username': request.username,
        'firstName': request.firstName,
        'lastName': request.lastName,
        'phoneNumber': request.phoneNumber,
        'dateOfBirth': request.dateOfBirth,
        'gender': request.gender,
        'language': request.language,
        'country': request.country,
        'password': request.password, // In real app, this should be hashed
        'isVerified': false,
      };

      // Generate and store mock OTP
      final mockOTP = '123456'; // Fixed OTP for testing
      _mockOTPs[request.email] = mockOTP;

      logger.i('Mock OTP for ${request.email}: $mockOTP'); // For testing

      return SignupResponse(
        status: 'success',
        statusCode: 201,
        message:
            'User registered successfully. Please check your email for verification.',
        data: SignupResponseData(
          user: SignupUser(
            id: userId,
            email: request.email,
            username: request.username,
          ),
          otpSent: true,
        ),
        meta: {},
        timestamp: DateTime.now().toIso8601String(),
      );
    } catch (error) {
      _handleError(error, 'Signup');
    }
  }

  @override
  Future<OTPResponse> verifyOTP(OTPRequest request) async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      // Check if user exists
      if (!_mockUsers.containsKey(request.email)) {
        throw APIErrorResponse(
          status: 'error',
          statusCode: 404,
          message: 'User not found',
          details: null,
          meta: {},
          timestamp: DateTime.now().toIso8601String(),
        );
      }

      // Check OTP
      final storedOTP = _mockOTPs[request.email];
      if (storedOTP != request.otp) {
        throw APIErrorResponse(
          status: 'error',
          statusCode: 400,
          message: 'Invalid OTP',
          details: null,
          meta: {},
          timestamp: DateTime.now().toIso8601String(),
        );
      }

      // Mark user as verified
      _mockUsers[request.email]?['isVerified'] = true;

      // Remove OTP after successful verification
      _mockOTPs.remove(request.email);

      final userData = _mockUsers[request.email]!;

      return OTPResponse(
        status: 'success',
        statusCode: 200,
        message: 'Email verified successfully',
        data: OTPResponseData(
          user: OTPUser(
            id: userData['id'],
            email: userData['email'],
            username: userData['username'],
          ),
        ),
        meta: {},
        timestamp: DateTime.now().toIso8601String(),
      );
    } catch (error) {
      _handleError(error, 'OTP verification');
    }
  }

  @override
  Future<void> resetOTP(ResendOTPRequest request) async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      // Check if user exists
      if (!_mockUsers.containsKey(request.email)) {
        throw APIErrorResponse(
          status: 'error',
          statusCode: 404,
          message: 'User not found',
          details: null,
          meta: {},
          timestamp: DateTime.now().toIso8601String(),
        );
      }

      // Generate new mock OTP
      final newOTP = '654321'; // New fixed OTP for testing
      _mockOTPs[request.email] = newOTP;

      logger.i('New Mock OTP for ${request.email}: $newOTP'); // For testing
    } catch (error) {
      _handleError(error, 'Resend OTP');
    }
  }

  @override
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      // Check if user exists
      if (!_mockUsers.containsKey(request.email)) {
        throw APIErrorResponse(
          status: 'error',
          statusCode: 404,
          message: 'User not found',
          details: null,
          meta: {},
          timestamp: DateTime.now().toIso8601String(),
        );
      }

      final userData = _mockUsers[request.email]!;

      // Check password
      if (userData['password'] != request.password) {
        throw APIErrorResponse(
          status: 'error',
          statusCode: 401,
          message: 'Invalid password',
          details: null,
          meta: {},
          timestamp: DateTime.now().toIso8601String(),
        );
      }

      // Check if user is verified
      if (userData['isVerified'] != true) {
        throw APIErrorResponse(
          status: 'error',
          statusCode: 403,
          message: 'Please verify your email first',
          details: null,
          meta: {},
          timestamp: DateTime.now().toIso8601String(),
        );
      }

      // Generate mock tokens
      final mockTokens = _generateMockTokens(userData['id']);

      return LoginResponse(
        status: 'success',
        statusCode: 200,
        message: 'Login successful',
        data: LoginResponseData(
          user: LoginUser(
            id: userData['id'],
            email: userData['email'],
            username: userData['username'],
          ),
          tokens: mockTokens,
        ),
        meta: {},
        timestamp: DateTime.now().toIso8601String(),
      );
    } catch (error) {
      _handleError(error, 'Login');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      // Mock logout - no action needed
    } catch (error) {
      _handleError(error, 'Logout');
    }
  }

  @override
  Future<LoginTokens> refreshToken(String refreshToken) async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      // Mock token refresh
      return _generateMockTokens('mock_user_id');
    } catch (error) {
      _handleError(error, 'Token refresh');
    }
  }

  @override
  Future<User> getCurrentUser() async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      // Return mock user data
      return User(
        id: 'mock_user_id',
        email: 'devidol.mm@gmail.com',
        username: 'testuser',
        firstName: 'Test',
        lastName: 'User',
        phoneNumber: '+959123456789',
        dateOfBirth: DateTime(1990, 1, 1),
        profilePicture: null,
        coverPhoto: null,
        bio: 'This is a mock user for testing',
        status: 'online',
        lastSeen: DateTime.now(),
        isVerified: true,
        verificationToken: null,
        resetPasswordToken: null,
        resetPasswordExpires: null,
        oauthProvider: null,
        oauthId: null,
        gender: 'male',
        language: 'en',
        country: 'US',
        privacySettings: PrivacySettings(),
        notificationSettings: NotificationSettings(),
        securitySettings: SecuritySettings(),
        deviceTokens: [
          DeviceToken(
            token: 'mock_device_token_1',
            platform: 'android',
            createdAt: DateTime.now(),
          ),
        ],
        subscribedTopics: [],
        contacts: [],
        blockedUsers: [],
        groups: [],
        callHistory: [],
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        updatedAt: DateTime.now(),
        isLocked: false,
        lockUntil: null,
        lockReason: null,
        lockCount: 0,
        twoFactorEnabled: false,
        twoFactorSecret: null,
        twoFactorBackupCodes: [],
        credentials: [],
        activeSessions: [
          ActiveSession(
            sessionId: 'mock_session_1',
            deviceType: 'mobile',
            userAgent: 'Flutter App',
            ipAddress: '192.168.1.1',
            lastActivity: DateTime.now(),
            createdAt: DateTime.now().subtract(const Duration(hours: 1)),
          ),
        ],
        publicKey: null,
        privateKeyEncrypted: null,
        keySalt: null,
        encryptionSettings: EncryptionSettings(lastKeyRotation: DateTime.now()),
      );
    } catch (error) {
      _handleError(error, 'Get current user');
    }
  }

  @override
  Future<bool> checkEmailExists(String email) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      return _mockUsers.containsKey(email);
    } catch (error) {
      _handleError(error, 'Check email exists');
    }
  }

  @override
  Future<bool> checkUsernameExists(String username) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      return _mockUsers.values.any((user) => user['username'] == username);
    } catch (error) {
      _handleError(error, 'Check username exists');
    }
  }

  // Helper methods for mock data generation
  String _generateMockId() {
    return 'mock_${DateTime.now().millisecondsSinceEpoch}';
  }

  LoginTokens _generateMockTokens(String userId) {
    return LoginTokens(
      accessToken: 'mock_access_token_$userId',
      refreshToken: 'mock_refresh_token_$userId',
    );
  }
}
