import 'package:hive_flutter/hive_flutter.dart';
import 'package:logger/Logger.dart';

import '../../data/models/models.dart';
import 'hive_encryption_service.dart';

class HiveBoxManager {
  final Logger _logger;

  static const String _usersBox = 'users';
  static const String _syncQueueBox = 'sync_queue';
  static const String _lastSyncBox = 'last_sync';
  static const String _apiCacheBox = 'api_cache';
  static const String _authBox = 'auth';
  static const String _appDataBox = 'app_data';

  late Box<User> _users;
  late Box<Map> _syncQueue;
  late Box<String> _lastSync;
  late Box<Map> _apiCache;
  late Box<Map> _auth;
  late Box<dynamic> _appData;

  HiveBoxManager(this._logger);

  Future<void> initializeHive() async {
    await Hive.initFlutter();
    await _registerAdapters();
  }

  Future<void> _registerAdapters() async {
    final adapters = <int, TypeAdapter>{
      0: UserAdapter(),
      1: PrivacySettingsAdapter(),
      2: NotificationSettingsAdapter(),
      3: SecuritySettingsAdapter(),
      4: EncryptionSettingsAdapter(),
      5: CredentialAdapter(),
      6: ActiveSessionAdapter(),
      7: DeviceTokenAdapter(),
    };

    for (final e in adapters.entries) {
      if (!Hive.isAdapterRegistered(e.key)) {
        Hive.registerAdapter(e.value);
      }
    }
    _logger.i('Adapters registered');
  }

  Future<void> openAllBoxes(HiveEncryptionService enc) async {
    _users = await enc.openEncryptedBox<User>(_usersBox);
    _syncQueue = await Hive.openBox<Map>(_syncQueueBox);
    _lastSync = await Hive.openBox<String>(_lastSyncBox);
    _apiCache = await Hive.openBox<Map>(_apiCacheBox,
        compactionStrategy: (_, d) => d > 50);
    _auth = await enc.openEncryptedBox<Map>(_authBox);
    _appData = await Hive.openBox<dynamic>(_appDataBox);
  }

  Future<void> closeAllBoxes() async {
    await Future.wait([
      _users.close(),
      _syncQueue.close(),
      _lastSync.close(),
      _apiCache.close(),
      _auth.close(),
      _appData.close(),
    ]);
  }

  // public getter for _appDataBox
  static String get appDataBox => _appDataBox;

  Box<User> get users => _users;
  Box<Map> get syncQueue => _syncQueue;
  Box<String> get lastSync => _lastSync;
  Box<Map> get apiCache => _apiCache;
  Box<Map> get auth => _auth;
  Box<dynamic> get appData => _appData;

  List<String> getBoxNames() => [
        _usersBox,
        _syncQueueBox,
        _lastSyncBox,
        _apiCacheBox,
        _authBox,
        _appDataBox
      ];
}
