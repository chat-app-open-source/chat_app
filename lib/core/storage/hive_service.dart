import 'package:hive_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/models/models.dart';
import '../utils/logger.dart';
import 'hive_box_manager.dart';
import 'hive_encryption_service.dart';
import 'hive_health_service.dart';
import 'hive_migration_service.dart';

part 'hive_service.g.dart';

@Riverpod(keepAlive: true)
HiveService hiveService(Ref ref) => HiveService();

class HiveService {
  final _logger = getLogger('HiveService');

  late final HiveBoxManager _boxManager;
  late final HiveMigrationService _migrationService;
  late final HiveEncryptionService _encryptionService;
  late final HiveHealthService _healthService;

  bool _initialized = false;

  HiveService() {
    // FIX: Pass logger to HiveBoxManager constructor
    _boxManager = HiveBoxManager(_logger);
    _migrationService = HiveMigrationService(_logger, _boxManager);
    _encryptionService = HiveEncryptionService(_logger);
    _healthService = HiveHealthService(_logger, _boxManager);
  }

  Future<void> init() async {
    if (_initialized) return;

    try {
      await _boxManager.initializeHive();
      await _migrationService.runMigrations();
      await _boxManager.openAllBoxes(_encryptionService);

      _initialized = true;
      _logger.i('HiveService initialized (v1.0.0)');
    } catch (e, stack) {
      _logger.e('Hive init failed', error: e, stackTrace: stack);
      await _handleInitFailure();
    }
  }

  Future<void> _handleInitFailure() async {
    _logger.w('Recovering from init failure...');
    try {
      await _boxManager.closeAllBoxes();
      await _migrationService.forceCleanMigration();
      await _boxManager.openAllBoxes(_encryptionService);
      _initialized = true;
      _logger.i('Recovery successful');
    } catch (e) {
      _logger.e('Recovery failed: $e');
      rethrow;
    }
  }

  // === USER OPERATIONS ===
  Future<void> saveUser(User user) async =>
      await _boxManager.users.put(user.id, user);
  Future<User?> getUser(String id) async => _boxManager.users.get(id);
  Future<List<User>> getAllUsers() async => _boxManager.users.values.toList();
  Future<void> deleteUser(String id) async =>
      await _boxManager.users.delete(id);
  Future<void> saveUsers(List<User> list) async {
    final map = {for (final u in list) u.id: u};
    await _boxManager.users.putAll(map);
  }

  // FIX: Add missing executeBatchOperations method
  Future<void> executeBatchOperations(List<Future<void>> operations) async {
    try {
      await Future.wait(operations);
    } catch (e) {
      _logger.e('Batch operations failed: $e');
      rethrow;
    }
  }

  Future<User?> getUserByEmail(String email) async {
    try {
      final all = await getAllUsers();
      return all.firstWhere(
        (u) => u.email == email,
        orElse: () => User(
          id: '',
          email: email,
          username: '',
          firstName: '',
          lastName: '',
          lastSeen: DateTime.now(),
          privacySettings: const PrivacySettings(),
          notificationSettings: NotificationSettings(),
          securitySettings: const SecuritySettings(),
          encryptionSettings:
              EncryptionSettings(lastKeyRotation: DateTime.now()),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          deviceTokens: [],
          credentials: [],
          activeSessions: [],
        ),
      );
    } catch (e) {
      _logger.e('getUserByEmail failed: $e');
      return null;
    }
  }

  // === SYNC QUEUE ===
  Future<void> queueSyncOperation(Map<String, dynamic> op) async {
    final id = DateTime.now().millisecondsSinceEpoch;
    await _boxManager.syncQueue.put(id, op);
  }

  Future<List<Map<String, dynamic>>> getPendingSyncOperations() async {
    return _boxManager.syncQueue.values
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  Future<void> removeSyncOperation(int id) async =>
      await _boxManager.syncQueue.delete(id);
  Future<void> clearSyncQueue() async => await _boxManager.syncQueue.clear();

  // === LAST SYNC ===
  Future<void> updateLastSync(String type) async {
    await _boxManager.lastSync
        .put('last_sync_$type', DateTime.now().toIso8601String());
  }

  Future<DateTime?> getLastSync(String type) async {
    final str = _boxManager.lastSync.get('last_sync_$type');
    return str != null ? DateTime.tryParse(str) : null;
  }

  // === AUTH & CACHE ===
  Future<void> saveAuthData(String key, Map<String, dynamic> data) async {
    await _boxManager.auth.put(key, data);
  }

  Future<Map<String, dynamic>?> getAuthData(String key) async {
    final data = _boxManager.auth.get(key);
    return data != null ? Map<String, dynamic>.from(data) : null;
  }

  Future<void> cacheApiResponse(String key, Map<String, dynamic> data) async {
    await _boxManager.apiCache.put(key, {
      'data': data,
      'cachedAt': DateTime.now().toIso8601String(),
    });
  }

  Future<Map<String, dynamic>?> getCachedApiResponse(String key) async {
    final cached = _boxManager.apiCache.get(key);
    return cached != null ? Map<String, dynamic>.from(cached) : null;
  }

  // === UTILITIES ===
  Future<void> clearAllData() async {
    await Future.wait([
      _boxManager.users.clear(),
      _boxManager.syncQueue.clear(),
      _boxManager.lastSync.clear(),
      _boxManager.apiCache.clear(),
      _boxManager.auth.clear(),
    ]);
  }

  Future<void> compactAllBoxes() async {
    await Future.wait([
      _boxManager.users.compact(),
      _boxManager.syncQueue.compact(),
      _boxManager.lastSync.compact(),
      _boxManager.apiCache.compact(),
      _boxManager.auth.compact(),
    ]);
  }

  Future<void> close() async {
    await _boxManager.closeAllBoxes();
    _initialized = false;
  }

  Future<bool> healthCheck() async => await _healthService.performHealthCheck();

  // === BOX ACCESSORS ===
  Box<User> get users => _boxManager.users;
  Box<Map> get syncQueue => _boxManager.syncQueue;
  Box<String> get lastSync => _boxManager.lastSync;
  Box<Map> get apiCache => _boxManager.apiCache;
  Box<Map> get auth => _boxManager.auth;
}
