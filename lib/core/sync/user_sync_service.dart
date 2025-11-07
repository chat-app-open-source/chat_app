import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logger/Logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../config/api_endpoint.dart';
import '../../data/models/models.dart';
import '../network/dio_client.dart';
import '../storage/hive_service.dart';
import '../utils/logger.dart';

part 'user_sync_service.g.dart';

@Riverpod(keepAlive: true)
UserSyncService userSyncService(Ref ref) {
  return UserSyncService(ref);
}

class UserSyncService {
  final Ref _ref;
  final Logger _logger = getLogger('UserSyncService');

  UserSyncService(this._ref);

  // Sync current user profile
  Future<void> syncCurrentUserProfile() async {
    try {
      final dio = _ref.read(dioClientProvider).dio;
      final hiveService = _ref.read(hiveServiceProvider);
      final response = await dio.get(ApiEndpoints.userProfile);

      final Map<String, dynamic> data = response.data is Map
          ? Map<String, dynamic>.from(response.data)
          : response.data as Map<String, dynamic>;

      final userResponse = UserResponse.fromJson(data);
      final user = userResponse.data.user;

      await hiveService.saveUser(user);
      await hiveService.updateLastSync('current_user');
      _logger.i('Current user profile synced: ${user.id}');
    } catch (e) {
      _logger.e('Current user profile sync failed: $e');
    }
  }

  Future<void> syncUserProfile(String userId) async {
    try {
      final dio = _ref.read(dioClientProvider).dio;
      final hiveService = _ref.read(hiveServiceProvider);

      final response = await dio.get('${ApiEndpoints.userProfile}/$userId');

      if (response.data['data'] != null) {
        final user = User.fromJson(response.data['data']);
        await hiveService.saveUser(user);
        await hiveService.updateLastSync('user_$userId');
        _logger.i('✅ User profile synced: $userId');
      } else {
        _logger.w('⚠️ No user data found for: $userId');
      }
    } catch (e) {
      _logger.e('❌ User profile sync failed: $e');
      // Don't rethrow to allow other sync operations to continue
    }
  }

  Future<void> syncAllUsers() async {
    try {
      final dio = _ref.read(dioClientProvider).dio;
      final hiveService = _ref.read(hiveServiceProvider);

      // Use the correct endpoint that exists in your backend
      final response = await dio.get(ApiEndpoints.userProfile);

      if (response.data['data'] != null) {
        // Handle single user response
        if (response.data['data'] is Map) {
          final user = User.fromJson(response.data['data']);
          await hiveService.saveUser(user);
          await hiveService.updateLastSync('current_user');
          _logger.i('✅ Current user synced: ${user.id}');
        }
        // Handle list of users response
        else if (response.data['data'] is List) {
          final users = (response.data['data'] as List)
              .map((userData) => User.fromJson(userData))
              .toList();

          await hiveService.saveUsers(users);
          await hiveService.updateLastSync('all_users');
          _logger.i('✅ All users synced: ${users.length} users');
        }
      } else {
        _logger.w('⚠️ No user data found in sync response');
      }
    } catch (e) {
      _logger.e('❌ Users sync failed: $e');
      // Don't rethrow to allow other sync operations to continue
    }
  }

  Future<void> syncMultipleUsers(List<User> users) async {
    try {
      final hiveService = _ref.read(hiveServiceProvider);

      // FIX: Use the new executeBatchOperations method
      final operations = <Future<void>>[];
      for (final user in users) {
        operations.add(hiveService.saveUser(user));
      }

      await hiveService.executeBatchOperations(operations);
      _logger.i('✅ Multiple users synced: ${users.length} users');
    } catch (e) {
      _logger.e('❌ Multiple users sync failed: $e');
      // Don't rethrow to allow graceful degradation
    }
  }

  Future<bool> shouldSyncUser(String userId) async {
    try {
      final hiveService = _ref.read(hiveServiceProvider);
      final lastSync = await hiveService.getLastSync('user_$userId');

      if (lastSync == null) return true;

      return DateTime.now().difference(lastSync) > const Duration(minutes: 5);
    } catch (e) {
      _logger.e('❌ Error checking sync need: $e');
      return true; // Sync by default if there's an error
    }
  }

  Future<List<User>> getCachedUsers() async {
    try {
      final hiveService = _ref.read(hiveServiceProvider);
      return await hiveService.getAllUsers();
    } catch (e) {
      _logger.e('❌ Get cached users failed: $e');
      return [];
    }
  }

  Future<User?> getCachedUser(String userId) async {
    try {
      final hiveService = _ref.read(hiveServiceProvider);
      return await hiveService.getUser(userId);
    } catch (e) {
      _logger.e('❌ Get cached user failed: $e');
      return null;
    }
  }

  Future<void> deleteUser(String userId) async {
    try {
      final hiveService = _ref.read(hiveServiceProvider);
      await hiveService.deleteUser(userId);
      _logger.i('✅ User deleted from cache: $userId');
    } catch (e) {
      _logger.e('❌ Delete user failed: $e');
      // Don't rethrow - this is a cache operation
    }
  }

  // New method: Sync users with pagination (if supported by backend)
  Future<void> syncUsersWithPagination({int page = 1, int limit = 50}) async {
    try {
      final dio = _ref.read(dioClientProvider).dio;
      final hiveService = _ref.read(hiveServiceProvider);

      // Check if this endpoint exists in your backend
      final response = await dio.get(
        '${ApiEndpoints.userProfile}/list',
        queryParameters: {'page': page, 'limit': limit},
      );

      if (response.data['data'] is List) {
        final users = (response.data['data'] as List)
            .map((userData) => User.fromJson(userData))
            .toList();

        await hiveService.saveUsers(users);
        await hiveService.updateLastSync('users_page_$page');

        _logger.i(
            '✅ Users synced with pagination: page $page, ${users.length} users');
      }
    } catch (e) {
      _logger.e('❌ Users pagination sync failed: $e');
      // Don't rethrow - this might be expected if endpoint doesn't exist
    }
  }

  // New method: Get stale users that need syncing
  Future<List<User>> getStaleUsers(
      {Duration maxAge = const Duration(hours: 1)}) async {
    try {
      final allUsers = await getCachedUsers();
      final staleUsers = <User>[];
      final hiveService = _ref.read(hiveServiceProvider);

      for (final user in allUsers) {
        final lastSync = await hiveService.getLastSync('user_${user.id}');
        if (lastSync == null || DateTime.now().difference(lastSync) > maxAge) {
          staleUsers.add(user);
        }
      }

      return staleUsers;
    } catch (e) {
      _logger.e('❌ Get stale users failed: $e');
      return [];
    }
  }

  // New method: Sync specific stale users
  Future<void> syncStaleUsers(
      {Duration maxAge = const Duration(hours: 1)}) async {
    try {
      final staleUsers = await getStaleUsers(maxAge: maxAge);
      if (staleUsers.isNotEmpty) {
        _logger.i('🔄 Syncing ${staleUsers.length} stale users');

        for (final user in staleUsers) {
          await syncUserProfile(user.id);
        }

        _logger.i('✅ Stale users sync completed');
      } else {
        _logger.i('✅ No stale users found');
      }
    } catch (e) {
      _logger.e('❌ Stale users sync failed: $e');
      // Don't rethrow to allow other operations to continue
    }
  }

  // NEW: Health check method
  Future<bool> healthCheck() async {
    try {
      final hiveService = _ref.read(hiveServiceProvider);
      final cachedUsers = await getCachedUsers();

      // Basic health check - if we can read cached users without error
      final isHealthy =
          cachedUsers.isNotEmpty || await hiveService.healthCheck();

      if (!isHealthy) {
        _logger.w('⚠️ UserSyncService health check failed');
      }

      return isHealthy;
    } catch (e) {
      _logger.e('❌ UserSyncService health check failed: $e');
      return false;
    }
  }
}
