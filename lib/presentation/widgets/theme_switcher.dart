import 'package:chat_app/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/theme/app_color.dart';
import '../../../../providers/providers.dart';

class ThemeSwitcher extends HookConsumerWidget {
  final bool isBottomSheet;

  const ThemeSwitcher({super.key, this.isBottomSheet = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTheme = ref.watch(themeNotifierProvider);
    final t = Translations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!isBottomSheet)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Text(
              t.settings.theme,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ...ThemeModeOption.values.map((mode) {
          final isSelected = currentTheme == mode;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Material(
              color: Colors.transparent,
              child: ListTile(
                onTap: () async {
                  await ref
                      .read(themeNotifierProvider.notifier)
                      .updateTheme(mode);
                  // No setState needed; provider watch handles rebuild
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                leading: _buildThemeIcon(mode, isSelected),
                title: Text(
                  _getThemeTranslation(mode, t),
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected
                        ? AppColors.primary
                        : isDark
                            ? AppColors.textSecondaryDark
                            : AppColors.textSecondaryLight,
                  ),
                ),
                trailing: isSelected
                    ? Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size: 16,
                        ),
                      )
                    : Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isDark
                                ? AppColors.textHintDark
                                : AppColors.textHintLight,
                            width: 2,
                          ),
                        ),
                      ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                tileColor: isSelected
                    ? AppColors.primary.withOpacity(0.08)
                    : isDark
                        ? AppColors.surfaceDark.withOpacity(0.5)
                        : AppColors.surfaceLight.withOpacity(0.7),
              ),
            ),
          );
        }),
        if (!isBottomSheet) const SizedBox(height: 8),
      ],
    );
  }

  String _getThemeTranslation(ThemeModeOption mode, Translations t) {
    switch (mode) {
      case ThemeModeOption.light:
        return t.settings.light;
      case ThemeModeOption.dark:
        return t.settings.dark;
      case ThemeModeOption.system:
        return t.settings.system;
    }
  }

  Widget _buildThemeIcon(ThemeModeOption mode, bool isSelected) {
    switch (mode) {
      case ThemeModeOption.light:
        return Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary
                : AppColors.textSecondaryLight.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary
                  : AppColors.textSecondaryLight.withOpacity(0.3),
              width: isSelected ? 2 : 1.5,
            ),
          ),
          child: Icon(
            Icons.light_mode_rounded,
            size: 18,
            color: isSelected ? Colors.white : AppColors.textSecondaryLight,
          ),
        );
      case ThemeModeOption.dark:
        return Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary
                : AppColors.textSecondaryLight.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary
                  : AppColors.textSecondaryLight.withOpacity(0.3),
              width: isSelected ? 2 : 1.5,
            ),
          ),
          child: Icon(
            Icons.dark_mode_rounded,
            size: 18,
            color: isSelected ? Colors.white : AppColors.textSecondaryLight,
          ),
        );
      case ThemeModeOption.system:
        return Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.primary
                : AppColors.textSecondaryLight.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary
                  : AppColors.textSecondaryLight.withOpacity(0.3),
              width: isSelected ? 2 : 1.5,
            ),
          ),
          child: Icon(
            Icons.settings_suggest_rounded,
            size: 18,
            color: isSelected ? Colors.white : AppColors.textSecondaryLight,
          ),
        );
    }
  }
}
