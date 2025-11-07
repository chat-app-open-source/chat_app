import 'package:chat_app/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'config/app.dart';
import 'core/storage/hive_service.dart';
import 'core/sync/sync_service.dart';
import 'core/utils/utils.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Performance optimizations
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // Initialize storage and services
  await GetStorage.init();
  await _initializeHiveWithErrorHandling();
  await _initializeLocale();

  final container = ProviderContainer();

  // Only initialize sync service after auth state is loaded
  WidgetsBinding.instance.addPostFrameCallback((_) {
    container.read(syncServiceProvider).initialize();
  });

  runApp(
    ProviderScope(
      child: TranslationProvider(
        child: MyApp(),
      ),
    ),
  );
}

Future<void> _initializeHiveWithErrorHandling() async {
  try {
    final hiveService = HiveService();
    await hiveService.init();

    // Perform health check
    final isHealthy = await hiveService.healthCheck();
    if (!isHealthy) {
      logger.w('⚠️ Hive health check failed, reinitializing...');
      await hiveService.clearAllData();
      await hiveService.init();
    }
  } catch (e) {
    logger.e('❌ Hive initialization failed: $e');
    // Try one more time with clean state
    try {
      final hiveService = HiveService();
      await hiveService.clearAllData();
      await hiveService.init();
    } catch (e2) {
      logger.e('❌ Hive reinitialization also failed: $e2');
      rethrow;
    }
  }
}

Future<void> _initializeLocale() async {
  try {
    final box = GetStorage();
    final storedLocale = box.read('locale');

    if (storedLocale == null) {
      LocaleSettings.useDeviceLocale();
    } else {
      switch (storedLocale) {
        case 'my':
          LocaleSettings.setLocale(AppLocale.my);
          break;
        case 'en':
        default:
          LocaleSettings.setLocale(AppLocale.en);
      }
    }
  } catch (e) {
    logger.e('❌ Locale initialization failed: $e');
    // Use device locale as fallback
    LocaleSettings.useDeviceLocale();
  }
}
