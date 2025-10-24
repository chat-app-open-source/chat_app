import 'package:chat_app/i18n/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/constants/constants.dart';
import '../core/theme/theme.dart';
import '../presentation/routes/routes.dart';
import '../providers/providers.dart';

class MyApp extends HookConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final navigatorKey = useMemoized(() => GlobalKey<NavigatorState>());
    final router = useMemoized(
      () => AppRouter.router(ref, navigatorKey),
      [],
    );

    final themeMode = ref.watch(themeNotifierProvider);
    final currentLocale = ref.watch(languageNotifierProvider);

    return MaterialApp.router(
      title: t.appName,
      theme: AppTheme.lightTheme(context),
      darkTheme: AppTheme.darkTheme(context),
      themeMode: _getThemeMode(themeMode),
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      locale: Locale(currentLocale.languageCode),
      supportedLocales: AppLocale.values
          .map((locale) => Locale(locale.languageCode))
          .toList(),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Performance improvements
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaleFactor:
                MediaQuery.of(context).textScaleFactor.clamp(0.8, 1.2),
          ),
          child: child ?? const SizedBox(),
        );
      },
    );
  }

  ThemeMode _getThemeMode(ThemeModeOption themeMode) {
    switch (themeMode) {
      case ThemeModeOption.light:
        return ThemeMode.light;
      case ThemeModeOption.dark:
        return ThemeMode.dark;
      case ThemeModeOption.system:
        return ThemeMode.system;
    }
  }
}
