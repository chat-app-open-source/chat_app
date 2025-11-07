import 'package:logger/Logger.dart';

import '../../data/models/models.dart';
import 'hive_box_manager.dart';

class HiveHealthService {
  final Logger _logger;
  final HiveBoxManager _box;

  HiveHealthService(this._logger, this._box);

  Future<bool> performHealthCheck() async {
    try {
      final testKey = '__health__';
      final testUser = User(
        id: testKey,
        email: 'test@test.com',
        username: 'test',
        firstName: 'Test',
        lastName: 'User',
        lastSeen: DateTime.now(),
        privacySettings: const PrivacySettings(),
        notificationSettings: NotificationSettings(),
        securitySettings: const SecuritySettings(),
        encryptionSettings: EncryptionSettings(lastKeyRotation: DateTime.now()),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        deviceTokens: [],
        credentials: [],
        activeSessions: [],
      );

      await _box.users.put(testKey, testUser);
      final ok = _box.users.get(testKey) != null;
      await _box.users.delete(testKey);
      return ok;
    } catch (e) {
      _logger.e('Health check failed: $e');
      return false;
    }
  }
}
