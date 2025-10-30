import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/theme/theme.dart';
import '../../../i18n/strings.g.dart';
import '../../../providers/providers.dart';
import '../../widgets/widgets.dart';

class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  void _showSettings(BuildContext context) {
    SettingsSelectionMenu.show(
      context,
      onLanguageSelected: () =>
          SettingsBottomSheet.show(context, showLanguage: true),
      onThemeSelected: () =>
          SettingsBottomSheet.show(context, showLanguage: false),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Translations.of(context);
    final scale = AppTheme.getScaleFactor(context);
    final screenHeight = MediaQuery.sizeOf(context).height;

    final authState = ref.watch(authNotifierProvider);
    final authNotifier = ref.read(authNotifierProvider.notifier);

    final scrollController = useScrollController();
    final isScrolled = useState(false);
    final sigmaValue = useState(1.0);
    final bottomSheetHeight = useState(screenHeight * 0.75);

    // Simple logout handler
    void handleLogout() async {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(t.common.logout),
          content: Text(t.common.logoutConfirm),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(t.common.cancel)),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(t.common.logout,
                  style: TextStyle(color: AppColors.error)),
            ),
          ],
        ),
      );

      if (confirmed != true || !context.mounted) return;

      await authNotifier.logout();
    }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          CustomSliverAppBar(
            title: t.appName,
            scrollController: scrollController,
            isScrolledNotifier: isScrolled,
            sigmaValueNotifier: sigmaValue,
            onSettingsTap: () => _showSettings(context),
          ),
          CustomSliverBottomSheet(
            scrollController: scrollController,
            bottomSheetHeightNotifier: bottomSheetHeight,
            sigmaValueNotifier: sigmaValue,
            screenHeight: screenHeight,
            initialChildSize: 0.88,
            minChildSize: 0.88,
            maxChildSize: 0.95,
            child: SingleChildScrollView(
              controller: scrollController,
              padding: EdgeInsets.symmetric(horizontal: 24 * scale),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 20 * scale),
                  CustomSliverHeader(
                    subtitle:
                        t.welcome(name: authState.user?.username ?? 'User'),
                    scrollController: scrollController,
                    isScrolledNotifier: isScrolled,
                  ),
                  SizedBox(height: 40 * scale),

                  // Welcome Card
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24)),
                    child: Container(
                      padding: EdgeInsets.all(24 * scale),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primary.withOpacity(0.1),
                            AppColors.primaryLight.withOpacity(0.05)
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.celebration_rounded,
                              size: 64 * scale, color: AppColors.primary),
                          SizedBox(height: 16 * scale),
                          Text(
                            t.welcome(
                                name: authState.user?.firstName ?? 'User'),
                            style: TextStyle(
                                fontSize: 24 * scale,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 8 * scale),
                          Text(t.home.welcomeMessage,
                              style: TextStyle(
                                  fontSize: 16 * scale,
                                  color: AppColors.secondary),
                              textAlign: TextAlign.center),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 40 * scale),
                  Text(t.home.quickActions,
                      style: TextStyle(
                          fontSize: 18 * scale, fontWeight: FontWeight.w600)),
                  SizedBox(height: 16 * scale),

                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 12 * scale,
                    mainAxisSpacing: 12 * scale,
                    childAspectRatio: 1.2,
                    children: [
                      _actionButton(
                          context, Icons.chat_rounded, t.home.newChat, () {}),
                      _actionButton(
                          context, Icons.search_rounded, t.home.search, () {}),
                      _actionButton(context, Icons.settings_rounded,
                          t.home.settings, () => _showSettings(context)),
                      _actionButton(context, Icons.logout_rounded,
                          t.common.logout, handleLogout),
                    ],
                  ),

                  SizedBox(height: 40 * scale),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(
      BuildContext context, IconData icon, String label, VoidCallback onTap) {
    final scale = AppTheme.getScaleFactor(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16 * scale),
        decoration: BoxDecoration(
          color: AppTheme.getColors(context).surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.primary.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 12,
                offset: const Offset(0, 4))
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28 * scale, color: AppColors.primary),
            SizedBox(height: 8 * scale),
            Text(label,
                style: TextStyle(
                    fontSize: 12 * scale,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}
