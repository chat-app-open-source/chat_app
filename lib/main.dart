import 'package:chat_app/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'config/app.dart';
import 'data/models/models.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await GetStorage.init();
  await _initializeHive();
  await _initializeLocale();

  runApp(
    ProviderScope(
      child: TranslationProvider(
        child: MyApp(),
      ),
    ),
  );
}

Future<void> _initializeHive() async {
  await Hive.initFlutter();
  // Users
  Hive.registerAdapter(UserAdapter());
  Hive.registerAdapter(CredentialAdapter());
  Hive.registerAdapter(ActiveSessionAdapter());
  Hive.registerAdapter(DeviceTokenAdapter());
  Hive.registerAdapter(EncryptionSettingsAdapter());
  Hive.registerAdapter(NotificationSettingsAdapter());
  Hive.registerAdapter(PrivacySettingsAdapter());
  Hive.registerAdapter(SecuritySettingsAdapter());

  await Hive.openBox<User>('users');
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
