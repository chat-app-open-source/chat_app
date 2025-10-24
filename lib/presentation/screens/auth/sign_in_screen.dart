import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/theme/theme.dart';
import '../../../core/utils/utils.dart';
import '../../../i18n/strings.g.dart';
import '../../routes/routes.dart';
import '../../widgets/widgets.dart';

class SignInScreen extends HookConsumerWidget {
  const SignInScreen({super.key});

  void _showSettings(BuildContext context) {
    SettingsSelectionMenu.show(
      context,
      onLanguageSelected: () => SettingsBottomSheet.show(
        context,
        showLanguage: true,
      ),
      onThemeSelected: () => SettingsBottomSheet.show(
        context,
        showLanguage: false,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Translations.of(context);
    final theme = Theme.of(context);
    final scale = AppTheme.getScaleFactor(context);
    final screenHeight = MediaQuery.of(context).size.height;

    // Track keyboard visibility
    final viewInsets = MediaQuery.of(context).viewInsets;
    final isKeyboardVisible = viewInsets.bottom > 0;

    // Adjust bottom sheet size based on keyboard visibility
    final initialSize = isKeyboardVisible ? 0.80 : 0.88;
    final minSize = isKeyboardVisible ? 0.80 : 0.88;
    final maxSize = isKeyboardVisible ? 0.80 : 0.88;

    final bottomSheetHeight = useState(screenHeight * 0.86);
    final scrollController = useScrollController();
    final isScrolled = useState(false);
    final sigmaValue = useState<double>(1.0);

    final formKey = useMemoized(() => GlobalKey<FormState>());
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final isLoading = useState(false);

    useEffect(() {
      return;
    }, [isKeyboardVisible]);

    Future<void> onSubmit() async {
      if (!formKey.currentState!.validate()) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(t.login.fail)),
        );
        return;
      }

      isLoading.value = true;
      await Future.delayed(const Duration(seconds: 2));
      isLoading.value = false;

      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(t.login.success),
          backgroundColor: AppColors.success,
        ),
      );

      context.go(RoutePaths.homePath);
    }

    return Scaffold(
      body: Stack(
        children: [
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 10 * scale),
                CustomSliverHeader(
                  subtitle: t.login.subtitle,
                  scrollController: scrollController,
                  isScrolledNotifier: isScrolled,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24 * scale),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Form
                      Form(
                        key: formKey,
                        child: Column(
                          children: [
                            CustomTextField(
                              labelText: t.login.email,
                              hintText: 'your@email.com',
                              prefixIcon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              validator: Validations.validateEmail,
                              controller: emailController,
                            ),
                            SizedBox(height: 20 * scale),
                            CustomTextField(
                              labelText: t.login.password,
                              hintText: '••••••••',
                              prefixIcon: Icons.lock_outline,
                              isPassword: true,
                              validator: Validations.validatePassword,
                              controller: passwordController,
                            ),
                          ],
                        ),
                      ),

                      // Forgot Password
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () =>
                              context.push(RoutePaths.forgotPassword),
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.primary,
                          ),
                          child: Text(
                            t.login.forgotPassword,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 24 * scale),

                      // Sign In Button
                      isLoading.value
                          ? const Center(child: CustomLoadingIndicator())
                          : ElevatedButton(
                              onPressed: onSubmit,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                foregroundColor: AppColors.surfaceLight,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                padding: EdgeInsets.symmetric(
                                  vertical: 16 * scale,
                                ),
                                elevation: 2,
                              ),
                              child: Text(
                                t.login.btnName,
                                style: theme.textTheme.labelLarge,
                              ),
                            ),
                      SizedBox(height: 24 * scale),

                      // Divider
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color:
                                  AppColors.textSecondaryLight.withOpacity(0.2),
                            ),
                          ),
                          Padding(
                            padding:
                                EdgeInsets.symmetric(horizontal: 16 * scale),
                            child: Text(
                              'OR',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: AppColors.textSecondaryLight
                                    .withOpacity(0.5),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color:
                                  AppColors.textSecondaryLight.withOpacity(0.2),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24 * scale),

                      // Social Login Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildSocialButton(context, icon: Icons.g_mobiledata),
                          SizedBox(width: 16 * scale),
                          _buildSocialButton(context, icon: Icons.facebook),
                          SizedBox(width: 16 * scale),
                          _buildSocialButton(context, icon: Icons.apple),
                        ],
                      ),
                      SizedBox(height: 32 * scale),

                      // Sign Up Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            t.login.noAccount,
                            style: theme.textTheme.bodyMedium,
                          ),
                          TextButton(
                            onPressed: () => context.push(RoutePaths.register),
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.primary,
                            ),
                            child: Text(
                              t.login.signUp,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                          height: MediaQuery.of(context).padding.bottom + 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialButton(
    BuildContext context, {
    required IconData icon,
  }) {
    final scale = AppTheme.getScaleFactor(context);

    return GestureDetector(
      onTap: () {},
      child: Container(
        width: 56 * scale,
        height: 56 * scale,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.textSecondaryLight.withOpacity(0.1),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.textPrimaryLight.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: AppColors.textSecondaryLight,
          size: 24 * scale,
        ),
      ),
    );
  }
}
