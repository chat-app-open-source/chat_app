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
    final userState = ref.watch(userNotifierProvider);
    final userNotifier = ref.read(userNotifierProvider.notifier);

    final scrollController = useScrollController();
    final isScrolled = useState(false);
    final sigmaValue = useState(1.0);
    final bottomSheetHeight = useState(screenHeight * 0.75);

    // Use Future.microtask to avoid modifying provider during build
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (authState.isAuthenticated && userState.user == null) {
          userNotifier.loadCurrentUser();
        }
      });
      return null;
    }, [authState.isAuthenticated, userState.user]);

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

    // Get user display data directly from state
    final displayName = userState.displayName;
    final fullName = userState.fullName;
    final username = userState.username;
    final email = userState.email;
    final profilePicture = userState.profilePicture;
    final bio = userState.bio;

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
                    subtitle: t.welcome(name: displayName),
                    scrollController: scrollController,
                    isScrolledNotifier: isScrolled,
                  ),
                  SizedBox(height: 40 * scale),

                  // Welcome Card with real user data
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
                          // Profile picture or default icon
                          if (profilePicture != null &&
                              profilePicture.isNotEmpty)
                            CircleAvatar(
                              radius: 32 * scale,
                              backgroundImage: NetworkImage(profilePicture),
                            )
                          else
                            Icon(Icons.person_rounded,
                                size: 64 * scale, color: AppColors.primary),

                          SizedBox(height: 16 * scale),

                          Text(
                            t.welcome(name: displayName),
                            style: TextStyle(
                                fontSize: 24 * scale,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary),
                            textAlign: TextAlign.center,
                          ),

                          if (fullName.isNotEmpty) ...[
                            SizedBox(height: 4 * scale),
                            Text(
                              fullName,
                              style: TextStyle(
                                  fontSize: 16 * scale,
                                  color: AppColors.secondary),
                              textAlign: TextAlign.center,
                            ),
                          ],

                          if (username.isNotEmpty) ...[
                            SizedBox(height: 4 * scale),
                            Text(
                              username,
                              style: TextStyle(
                                  fontSize: 14 * scale,
                                  color: AppColors.secondary.withOpacity(0.7)),
                              textAlign: TextAlign.center,
                            ),
                          ],

                          if (bio != null && bio.isNotEmpty) ...[
                            SizedBox(height: 12 * scale),
                            Text(
                              bio,
                              style: TextStyle(
                                  fontSize: 14 * scale,
                                  color: AppColors.secondary),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ] else ...[
                            SizedBox(height: 8 * scale),
                            Text(t.home.welcomeMessage,
                                style: TextStyle(
                                    fontSize: 16 * scale,
                                    color: AppColors.secondary),
                                textAlign: TextAlign.center),
                          ],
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

                  // User info section
                  if (userState.user != null) ...[
                    SizedBox(height: 40 * scale),
                    Text(t.home.userInfo,
                        style: TextStyle(
                            fontSize: 18 * scale, fontWeight: FontWeight.w600)),
                    SizedBox(height: 16 * scale),
                    Card(
                      child: Padding(
                        padding: EdgeInsets.all(16 * scale),
                        child: Column(
                          children: [
                            _infoRow(context, Icons.email_rounded,
                                t.common.email, email),
                            _infoRow(context, Icons.person_rounded,
                                t.common.username, username),
                            _infoRow(
                                context,
                                Icons.calendar_today_rounded,
                                t.common.memberSince,
                                _formatDate(userState.user!.createdAt)),
                            _infoRow(
                                context,
                                Icons.visibility_rounded,
                                t.common.lastSeen,
                                _formatDate(userState.user!.lastSeen)),
                          ],
                        ),
                      ),
                    ),
                  ],

                  // Loading state
                  if (userState.isLoading) ...[
                    SizedBox(height: 40 * scale),
                    Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    ),
                  ],

                  // Error state
                  if (userState.error != null) ...[
                    SizedBox(height: 40 * scale),
                    Container(
                      padding: EdgeInsets.all(16 * scale),
                      decoration: BoxDecoration(
                        color: AppColors.error.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline, color: AppColors.error),
                          SizedBox(width: 12 * scale),
                          Expanded(
                            child: Text(
                              userState.error!,
                              style: TextStyle(
                                fontSize: 14 * scale,
                                color: AppColors.error,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.close, size: 20 * scale),
                            onPressed: () => ref
                                .read(userNotifierProvider.notifier)
                                .clearError(),
                          ),
                        ],
                      ),
                    ),
                  ],

                  SizedBox(height: 40 * scale),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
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

  Widget _infoRow(
      BuildContext context, IconData icon, String label, String value) {
    final scale = AppTheme.getScaleFactor(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8 * scale),
      child: Row(
        children: [
          Icon(icon, size: 20 * scale, color: AppColors.primary),
          SizedBox(width: 12 * scale),
          Expanded(
            flex: 2,
            child: Text(label,
                style: TextStyle(
                    fontSize: 14 * scale,
                    fontWeight: FontWeight.w600,
                    color: AppColors.secondary)),
          ),
          Expanded(
            flex: 3,
            child: Text(value,
                style:
                    TextStyle(fontSize: 14 * scale, color: AppColors.secondary),
                textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }
}
