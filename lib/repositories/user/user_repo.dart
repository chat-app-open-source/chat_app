import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_client.dart';
import '../../../../core/storage/hive_service.dart';
import '../../../../core/utils/utils.dart';
import '../../../data/models/models.dart';
import '../../config/api_endpoint.dart';

part 'user_repo.g.dart';

abstract class BaseUserRepository {
  Future<User> getCurrentUser({bool forceRefresh = false});
  Future<User> getUserById(String userId);
  Future<List<User>> searchUsers(String query);
  Future<User> updateProfile(User user);
  Future<void> updateProfilePicture(String imagePath);
  Future<void> updateCoverPhoto(String imagePath);
  Future<void> updatePrivacySettings(PrivacySettings settings);
  Future<void> updateNotificationSettings(NotificationSettings settings);
  Future<void> updateSecuritySettings(SecuritySettings settings);
  Future<void> deleteAccount();
}

@Riverpod(keepAlive: true)
UserRepository userRepository(Ref ref) {
  return UserRepository(ref);
}

class UserRepository implements BaseUserRepository {
  final Ref _ref;
  final HiveService _hiveService;

  UserRepository(this._ref) : _hiveService = _ref.read(hiveServiceProvider);

  Never _handleError(dynamic error, String operation) {
    if (error is SocketException) {
      throw NetworkError.noInternet();
    } else if (error is HttpException) {
      throw NetworkError.serverError('HTTP error: ${error.message}');
    } else if (error is APIErrorResponse) {
      throw error;
    } else if (error is DioException) {
      final response = error.response;
      final responseData = response?.data;
      if (responseData is Map<String, dynamic>) {
        throw APIErrorResponse(
          status: responseData['status'] ?? 'error',
          statusCode: response?.statusCode ?? 500,
          message:
              responseData['message'] ?? error.message ?? '$operation failed',
          details: responseData['details'],
          meta: responseData['meta'] ?? {},
          timestamp:
              responseData['timestamp'] ?? DateTime.now().toIso8601String(),
        );
      }
      throw NetworkError.serverError(
          error.message ?? '$operation failed (server error)');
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
  Future<User> getCurrentUser({bool forceRefresh = false}) async {
    if (!forceRefresh) {
      final cachedUser = await _getLatestCachedUser();
      if (cachedUser != null) {
        // Fetch fresh user data in background
        unawaited(_fetchFreshUserData());
        return cachedUser;
      }
    }
    return await _fetchFreshUserData();
  }

  Future<User> _fetchFreshUserData() async {
    try {
      final dio = _ref.read(dioClientProvider).dio;
      final response = await dio.get(ApiEndpoints.userProfile);
      logger.i('Raw user profile response: ${response.data}');

      // FIXED: Cast safely with .cast()
      final data = response.data as Map<String, dynamic>;
      // DEBUG: Log null fields
      logNullFields(data, prefix: 'User Profile API');

      final userResponse = UserResponse.fromJson(data);
      final user = userResponse.data.user;

      if (user.id.isEmpty) {
        throw APIErrorResponse(
          status: 'error',
          statusCode: 404,
          message: 'User profile not found',
          details: null,
          meta: {},
          timestamp: DateTime.now().toIso8601String(),
        );
      }

      await _hiveService.saveUser(user);
      logger.i('User fetched and saved: ${user.id}');
      return user;
    } catch (error, stackTrace) {
      logger.e('Failed to fetch user data',
          error: error, stackTrace: stackTrace);

      if (error is SocketException ||
          (error is DioException &&
              error.type == DioExceptionType.connectionError)) {
        final cachedUser = await _getLatestCachedUser();
        if (cachedUser != null) {
          logger.w('Using cached user data (offline)');
          return cachedUser;
        }
      }

      _handleError(error, 'Get current user');
    }
  }

  @override
  Future<User> getUserById(String userId) async {
    try {
      final dio = _ref.read(dioClientProvider).dio;
      final response = await dio.get(ApiEndpoints.getUserById(userId));
      final userResponse =
          UserResponse.fromJson(response.data as Map<String, dynamic>);
      final user = userResponse.data.user;
      await _hiveService.saveUser(user);
      return user;
    } catch (error) {
      _handleError(error, 'Get user by ID');
    }
  }

  @override
  Future<List<User>> searchUsers(String query) async {
    try {
      final dio = _ref.read(dioClientProvider).dio;
      final response = await dio.get(
        ApiEndpoints.searchUsers,
        queryParameters: {'q': query},
      );
      final data = response.data as Map<String, dynamic>;
      final usersData = (data['data'] as List?) ?? [];
      final users = usersData
          .map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList();

      for (final user in users) {
        await _hiveService.saveUser(user);
      }
      return users;
    } catch (error) {
      _handleError(error, 'Search users');
    }
  }

  @override
  Future<User> updateProfile(User user) async {
    try {
      final dio = _ref.read(dioClientProvider).dio;
      final response =
          await dio.put(ApiEndpoints.updateProfile, data: user.toJson());
      final userResponse =
          UserResponse.fromJson(response.data as Map<String, dynamic>);
      final updatedUser = userResponse.data.user;
      await _hiveService.saveUser(updatedUser);
      return updatedUser;
    } catch (error) {
      _handleError(error, 'Update profile');
    }
  }

  @override
  Future<void> updateProfilePicture(String imagePath) async {
    try {
      final dio = _ref.read(dioClientProvider).dio;
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(imagePath),
      });
      await dio.post(ApiEndpoints.updateProfilePicture, data: formData);
    } catch (error) {
      _handleError(error, 'Update profile picture');
    }
  }

  @override
  Future<void> updateCoverPhoto(String imagePath) async {
    try {
      final dio = _ref.read(dioClientProvider).dio;
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(imagePath),
      });
      await dio.post(ApiEndpoints.updateCoverPhoto, data: formData);
    } catch (error) {
      _handleError(error, 'Update cover photo');
    }
  }

  @override
  Future<void> updatePrivacySettings(PrivacySettings settings) async {
    try {
      final dio = _ref.read(dioClientProvider).dio;
      await dio.put(ApiEndpoints.updatePrivacy, data: settings.toJson());
      final currentUser = await _getLatestCachedUser();
      if (currentUser != null) {
        await _hiveService
            .saveUser(currentUser.copyWith(privacySettings: settings));
      }
    } catch (error) {
      _handleError(error, 'Update privacy settings');
    }
  }

  @override
  Future<void> updateNotificationSettings(NotificationSettings settings) async {
    try {
      final dio = _ref.read(dioClientProvider).dio;
      await dio.put(ApiEndpoints.updateNotifications, data: settings.toJson());
      final currentUser = await _getLatestCachedUser();
      if (currentUser != null) {
        await _hiveService
            .saveUser(currentUser.copyWith(notificationSettings: settings));
      }
    } catch (error) {
      _handleError(error, 'Update notification settings');
    }
  }

  @override
  Future<void> updateSecuritySettings(SecuritySettings settings) async {
    try {
      final dio = _ref.read(dioClientProvider).dio;
      await dio.put(ApiEndpoints.updateSecurity, data: settings.toJson());
      final currentUser = await _getLatestCachedUser();
      if (currentUser != null) {
        await _hiveService
            .saveUser(currentUser.copyWith(securitySettings: settings));
      }
    } catch (error) {
      _handleError(error, 'Update security settings');
    }
  }

  @override
  Future<void> deleteAccount() async {
    try {
      final dio = _ref.read(dioClientProvider).dio;
      await dio.delete(ApiEndpoints.deleteAccount);
      final currentUser = await _getLatestCachedUser();
      if (currentUser != null) {
        await _hiveService.deleteUser(currentUser.id);
      }
    } catch (error) {
      _handleError(error, 'Delete account');
    }
  }

  Future<User?> _getLatestCachedUser() async {
    try {
      final users = await _hiveService.getAllUsers();
      if (users.isEmpty) return null;
      users.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      return users.first;
    } catch (e) {
      logger.e('⚠️ Error getting latest cached user: $e');
      return null;
    }
  }
}
