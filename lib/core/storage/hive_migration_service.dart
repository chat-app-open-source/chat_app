import 'package:hive_flutter/hive_flutter.dart';
import 'package:logger/Logger.dart';

import 'hive_box_manager.dart';

class HiveMigrationService {
  final Logger _logger;
  final HiveBoxManager _boxManager;

  // === CURRENT SCHEMA VERSION ===
  static const int _currentSchemaVersion = 1;
  static const String _schemaVersionKey = 'hive_schema_version';

  HiveMigrationService(this._logger, this._boxManager);

  Future<void> runMigrations() async {
    final saved = await _getSavedSchemaVersion();

    if (saved == _currentSchemaVersion) {
      _logger.i('Schema up to date: v$saved');
      return;
    }

    _logger.w('Migration: v$saved → v$_currentSchemaVersion');

    for (int v = saved + 1; v <= _currentSchemaVersion; v++) {
      await _runMigrationTo(v);
    }

    await _saveSchemaVersion(_currentSchemaVersion);
    _logger.i('Migration completed to v$_currentSchemaVersion');
  }

  Future<int> _getSavedSchemaVersion() async {
    try {
      // public getter instead of private field
      final box = await Hive.openBox<dynamic>(HiveBoxManager.appDataBox);
      final version = box.get(_schemaVersionKey) as int?;
      await box.close();
      return version ?? 0;
    } catch (e) {
      return 0;
    }
  }

  Future<void> _saveSchemaVersion(int version) async {
    final box = await Hive.openBox<dynamic>(HiveBoxManager.appDataBox);
    await box.put(_schemaVersionKey, version);
    await box.close();
  }

  Future<void> _runMigrationTo(int version) async {
    switch (version) {
      case 1:
        await _migrateToV1();
        break;

      // === FUTURE MIGRATIONS (COMMENTED OUT) ===
      /*
      case 2:
        await _migrateToV2();
        break;

      case 3:
        await _migrateToV3();
        break;
      */
    }
  }

  // === v1.0.0: Initial Schema ===
  Future<void> _migrateToV1() async {
    _logger.i('Initializing v1.0.0 schema...');
    await _cleanupCorruptedBoxes();
  }

  // === CORRUPTION CLEANUP ===
  Future<void> _cleanupCorruptedBoxes() async {
    final boxes = _boxManager.getBoxNames();
    for (final name in boxes) {
      if (await Hive.boxExists(name)) {
        await Hive.deleteBoxFromDisk(name);
        _logger.i('Cleaned corrupted box: $name');
      }
    }
  }

  // === FORCE CLEAN MIGRATION ===
  Future<void> forceCleanMigration() async {
    _logger.w('Force clean migration...');
    await _cleanupCorruptedBoxes();
    await _saveSchemaVersion(0);
    await runMigrations();
  }

  Future<int> getCurrentSchemaVersion() async => await _getSavedSchemaVersion();
}
