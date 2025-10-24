import 'package:chat_app/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/theme/app_color.dart';
import '../../../../providers/providers.dart';

class LanguageSwitcher extends HookConsumerWidget {
  final bool isBottomSheet;

  const LanguageSwitcher({super.key, this.isBottomSheet = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(languageNotifierProvider);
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
              t.settings.language,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ...AppLocale.values.map((locale) {
          final isSelected = currentLocale == locale;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Material(
              color: Colors.transparent,
              child: ListTile(
                onTap: () async {
                  await ref
                      .read(languageNotifierProvider.notifier)
                      .updateLanguage(locale);
                  // No setState needed; provider watch handles rebuild
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                leading: _buildLanguageFlag(locale.languageCode, isSelected),
                title: Text(
                  _getLanguageTranslation(locale, t),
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

  String _getLanguageTranslation(AppLocale locale, Translations t) {
    switch (locale) {
      case AppLocale.en:
        return t.settings.english;
      case AppLocale.my:
        return t.settings.myanmar;
    }
  }

  Widget _buildLanguageFlag(String languageCode, bool isSelected) {
    return Container(
      width: 36,
      height: 28,
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primary
            : AppColors.textSecondaryLight.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSelected
              ? AppColors.primary
              : AppColors.textSecondaryLight.withOpacity(0.3),
          width: isSelected ? 2 : 1.5,
        ),
      ),
      child: Center(
        child: Text(
          languageCode == 'en' ? 'EN' : 'MY',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: isSelected ? Colors.white : AppColors.textSecondaryLight,
          ),
        ),
      ),
    );
  }
}
