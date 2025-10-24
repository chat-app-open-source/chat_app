import 'package:get_storage/get_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/constants/constants.dart';

part 'theme_provider.g.dart';

@Riverpod(keepAlive: true)
class ThemeNotifier extends _$ThemeNotifier {
  static const String _themeKey = 'theme_mode';

  @override
  ThemeModeOption build() {
    final box = GetStorage();
    final savedTheme = box.read<String>(_themeKey);
    return ThemeModeOption.values.firstWhere(
      (mode) => mode.toString() == savedTheme,
      orElse: () => ThemeModeOption.system,
    );
  }

  Future<void> updateTheme(ThemeModeOption newTheme) async {
    if (state != newTheme) {
      state = newTheme;
      final box = GetStorage();
      await box.write(_themeKey, newTheme.toString());
    }
  }
}
