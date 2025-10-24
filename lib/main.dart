import 'package:chat_app/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'config/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Performance improvement
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // Initialize storage first
  await GetStorage.init();

  // Initialize locale settings
  await _initializeLocale();

  runApp(
    ProviderScope(
      child: TranslationProvider(
        child: MyApp(),
      ),
    ),
  );
}

Future<void> _initializeLocale() async {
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
}
