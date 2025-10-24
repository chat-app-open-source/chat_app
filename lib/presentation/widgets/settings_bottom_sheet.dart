import 'package:chat_app/i18n/strings.g.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_color.dart';
import 'language_switcher.dart';
import 'theme_switcher.dart';

class SettingsBottomSheet extends StatelessWidget {
  final bool showLanguage;
  final BuildContext parentContext;

  const SettingsBottomSheet({
    super.key,
    required this.showLanguage,
    required this.parentContext,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final t = Translations.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      constraints: BoxConstraints(
        maxHeight: showLanguage
            ? MediaQuery.of(context).size.height * 0.38
            : MediaQuery.of(context).size.height * 0.44,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.backgroundDark.withOpacity(0.95)
            : AppColors.backgroundLight.withOpacity(0.95),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.3 : 0.15),
            blurRadius: 24,
            offset: const Offset(0, 8),
            spreadRadius: -4,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header with drag handle and back button
          Container(
            padding: const EdgeInsets.only(top: 16, bottom: 10),
            child: Column(
              children: [
                // Drag handle
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 48,
                  height: 5,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradientHorizontal,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(height: 16),
                // Title with back button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      // Back button to selection menu
                      // InkWell(
                      //   onTap: () {
                      //     Navigator.of(context).pop();
                      //     // Use the parent context to show selection menu
                      //     _showSelectionMenu();
                      //   },
                      //   borderRadius: BorderRadius.circular(12),
                      //   child: AnimatedContainer(
                      //     duration: const Duration(milliseconds: 300),
                      //     padding: const EdgeInsets.all(8),
                      //     decoration: BoxDecoration(
                      //       color: isDark
                      //           ? AppColors.cardDark
                      //           : AppColors.cardLight,
                      //       borderRadius: BorderRadius.circular(12),
                      //       border: Border.all(
                      //         color: isDark
                      //             ? AppColors.textSecondaryDark.withOpacity(0.3)
                      //             : AppColors.textSecondaryLight
                      //                 .withOpacity(0.3),
                      //       ),
                      //     ),
                      //     child: Icon(
                      //       Icons.arrow_back_rounded,
                      //       color: isDark
                      //           ? AppColors.textSecondaryDark
                      //           : AppColors.textSecondaryLight,
                      //       size: 20,
                      //     ),
                      //   ),
                      // ),
                      const SizedBox(width: 12),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradientSoft,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.2),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                          showLanguage
                              ? Icons.language_rounded
                              : Icons.palette_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          showLanguage ? t.settings.language : t.settings.theme,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryLight,
                            letterSpacing: -0.2,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () => Navigator.of(context).pop(),
                        borderRadius: BorderRadius.circular(12),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.cardDark
                                : AppColors.cardLight,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isDark
                                  ? AppColors.textSecondaryDark.withOpacity(0.3)
                                  : AppColors.textSecondaryLight
                                      .withOpacity(0.3),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.close_rounded,
                            color: isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondaryLight,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Divider
          Divider(
            height: 1,
            thickness: 1,
            color: isDark
                ? AppColors.textSecondaryDark.withOpacity(0.15)
                : AppColors.textSecondaryLight.withOpacity(0.15),
          ),
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: showLanguage
                  ? const LanguageSwitcher(isBottomSheet: true)
                  : const ThemeSwitcher(isBottomSheet: true),
            ),
          ),
          // Bottom padding for safe area
          SizedBox(height: MediaQuery.of(context).padding.bottom + 12),
        ],
      ),
    );
  }

  // void _showSelectionMenu() {
  //   Future.delayed(const Duration(milliseconds: 100), () {
  //     if (parentContext.mounted) {
  //       SettingsSelectionMenu.show(
  //         parentContext,
  //         onLanguageSelected: () => SettingsBottomSheet.show(
  //           parentContext,
  //           showLanguage: true,
  //         ),
  //         onThemeSelected: () => SettingsBottomSheet.show(
  //           parentContext,
  //           showLanguage: false,
  //         ),
  //       );
  //     }
  //   });
  // }

  // Static method to show the bottom sheet with smooth animation
  static Future<void> show(BuildContext context,
      {required bool showLanguage}) async {
    if (!context.mounted) return;

    await showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withOpacity(0.5),
      isDismissible: true,
      enableDrag: true,
      useSafeArea: true,
      builder: (context) => SettingsBottomSheet(
        showLanguage: showLanguage,
        parentContext: context,
      ),
    );
  }
}
