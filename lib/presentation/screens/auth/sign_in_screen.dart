import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/theme/theme.dart';
import '../../../core/utils/utils.dart';
import '../../../i18n/strings.g.dart';
import '../../../providers/providers.dart';
import '../../routes/routes.dart';
import '../../widgets/widgets.dart';

class SignInScreen extends HookConsumerWidget {
  const SignInScreen({super.key});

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
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final isKeyboardVisible = viewInsets.bottom > 100;

    // Dynamic bottom sheet size
    final initialSize = isKeyboardVisible ? 0.75 : 0.88;
    final minSize = isKeyboardVisible ? 0.75 : 0.88;
    final maxSize = 0.95;

    final formKey = useMemoized(() => GlobalKey<FormState>());
    final emailCtrl = useTextEditingController();
    final passCtrl = useTextEditingController();

    final scrollController = useScrollController();
    final isScrolled = useState(false);
    final sigmaValue = useState(1.0);
    final bottomSheetHeight = useState(screenHeight * 0.86);

    // Listen to auth state
    final authState = ref.watch(authNotifierProvider);
    final authNotifier = ref.read(authNotifierProvider.notifier);

    // Auto-submit when success
    useEffect(() {
      if (authState.isAuthenticated && context.mounted) {
        context.go(RoutePaths.homePath);
      }
      return null;
    }, [authState.isAuthenticated]);

    // Handle error
    useEffect(() {
      if (authState.error != null && context.mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          logger.e('Error: ${authState.error}');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(authState.error!),
                backgroundColor: AppColors.error),
          );
        });
      }
      return null;
    }, [authState.error]);

    Future<void> onSubmit() async {
      if (!formKey.currentState!.validate()) return;

      await authNotifier.login(
        email: emailCtrl.text.trim(),
        password: passCtrl.text,
        deviceTokens: [],
      );
    }

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // App Bar
          CustomSliverAppBar(
            title: t.login.title,
            scrollController: scrollController,
            isScrolledNotifier: isScrolled,
            sigmaValueNotifier: sigmaValue,
            onSettingsTap: () => _showSettings(context),
          ),

          // Draggable Bottom Sheet
          CustomSliverBottomSheet(
            scrollController: scrollController,
            bottomSheetHeightNotifier: bottomSheetHeight,
            sigmaValueNotifier: sigmaValue,
            screenHeight: screenHeight,
            initialChildSize: initialSize,
            minChildSize: minSize,
            maxChildSize: maxSize,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24 * scale),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 10 * scale),
                  CustomSliverHeader(
                    subtitle: t.login.subtitle,
                    scrollController: scrollController,
                    isScrolledNotifier: isScrolled,
                  ),
                  SizedBox(height: 24 * scale),

                  // Form
                  Form(
                    key: formKey,
                    child: Column(
                      children: [
                        CustomTextFormField(
                          labelText: t.login.email,
                          hintText: 'your@email.com',
                          prefixIcon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                          validator: (v) => Validations.validateEmail(v, t),
                          controller: emailCtrl,
                          autofocus: true,
                        ),
                        SizedBox(height: 20 * scale),
                        CustomPasswordFormField(
                          labelText: t.login.password,
                          hintText: '••••••••',
                          validator: (v) =>
                              Validations.validateLoginPassword(v, t),
                          controller: passCtrl,
                        ),
                      ],
                    ),
                  ),

                  // Forgot Password
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => context.push(RoutePaths.forgotPassword),
                      child: Text(
                        t.login.forgotPassword,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14 * scale,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24 * scale),

                  // Sign In Button
                  authState.isLoading
                      ? const Center(child: CustomLoadingIndicator())
                      : ElevatedButton(
                          onPressed: onSubmit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.surfaceLight,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                            padding: EdgeInsets.symmetric(vertical: 16 * scale),
                            elevation: 2,
                          ),
                          child: Text(t.login.btnName,
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600)),
                        ),
                  SizedBox(height: 24 * scale),

                  // Divider
                  Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16 * scale),
                        child: Text('OR',
                            style: TextStyle(
                                color: AppColors.textSecondaryLight
                                    .withOpacity(0.6),
                                fontSize: 14 * scale)),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),
                  SizedBox(height: 24 * scale),

                  // Social Login
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _socialButton(context, Icons.g_mobiledata_rounded),
                      SizedBox(width: 16 * scale),
                      _socialButton(context, Icons.facebook),
                      SizedBox(width: 16 * scale),
                      _socialButton(context, Icons.apple),
                    ],
                  ),
                  SizedBox(height: 32 * scale),

                  // Sign Up Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(t.login.noAccount,
                          style: TextStyle(fontSize: 14 * scale)),
                      TextButton(
                        onPressed: () => context.push(RoutePaths.register),
                        child: Text(
                          t.login.signUp,
                          style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                              fontSize: 14 * scale),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: MediaQuery.paddingOf(context).bottom + 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _socialButton(BuildContext context, IconData icon) {
    final scale = AppTheme.getScaleFactor(context);
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 56 * scale,
        height: 56 * scale,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border:
              Border.all(color: AppColors.textSecondaryLight.withOpacity(0.2)),
          color: AppColors.surfaceLight,
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2)),
          ],
        ),
        child:
            Icon(icon, color: AppColors.textSecondaryLight, size: 24 * scale),
      ),
    );
  }
}
