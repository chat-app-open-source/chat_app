import 'package:get_storage/get_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../i18n/strings.g.dart';

part 'language_provider.g.dart';

@Riverpod(keepAlive: true)
class LanguageNotifier extends _$LanguageNotifier {
  static const String _localeKey = 'locale';

  @override
  AppLocale build() {
    final box = GetStorage();
    final savedLocale = box.read<String>(_localeKey);
    return AppLocale.values.firstWhere(
      (locale) => locale.languageCode == savedLocale,
      orElse: () {
        LocaleSettings.useDeviceLocale();
        return AppLocale.en;
      },
    );
  }

  Future<void> updateLanguage(AppLocale newLocale) async {
    if (state != newLocale) {
      state = newLocale;
      LocaleSettings.setLocale(newLocale);
      final box = GetStorage();
      await box.write(_localeKey, newLocale.languageCode);
    }
  }
}
