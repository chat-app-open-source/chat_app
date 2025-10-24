import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/theme/theme.dart';
import '../../../core/utils/utils.dart';
import '../../../i18n/strings.g.dart';
import '../../routes/routes.dart';
import '../../widgets/widgets.dart';

class SignUpScreen extends HookConsumerWidget {
  const SignUpScreen({super.key});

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
    final colors = AppTheme.getColors(context);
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
    final nameController = useTextEditingController();
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final confirmPasswordController = useTextEditingController();
    final isLoading = useState(false);
    final agreedToTerms = useState(false);

    useEffect(() {
      return;
    }, [isKeyboardVisible]);

    Future<void> onSubmit() async {
      if (!formKey.currentState!.validate()) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(t.signup.fail)),
        );
        return;
      }

      if (!agreedToTerms.value) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(t.signup.agreeTermsRequired)),
        );
        return;
      }

      isLoading.value = true;
      await Future.delayed(const Duration(seconds: 2));
      isLoading.value = false;

      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(t.signup.success),
          backgroundColor: AppColors.success,
        ),
      );
      context.go(RoutePaths.homePath);
    }

    return Scaffold(
      body: Stack(
        children: [
          CustomSliverAppBar(
            title: t.signup.title,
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
            initialChildSize: initialSize,
            minChildSize: minSize,
            maxChildSize: maxSize,
            screenHeight: screenHeight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 10 * scale),
                CustomSliverHeader(
                  subtitle: t.signup.subtitle,
                  scrollController: scrollController,
                  isScrolledNotifier: isScrolled,
                ),

                // Form and other content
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
                              labelText: t.signup.name,
                              hintText: 'John Doe',
                              prefixIcon: Icons.person_outline,
                              validator: Validations.validateName,
                              controller: nameController,
                            ),
                            SizedBox(height: 20 * scale),
                            CustomTextField(
                              labelText: t.signup.email,
                              hintText: 'your@email.com',
                              prefixIcon: Icons.email_outlined,
                              keyboardType: TextInputType.emailAddress,
                              validator: Validations.validateEmail,
                              controller: emailController,
                            ),
                            SizedBox(height: 20 * scale),
                            CustomTextField(
                              labelText: t.signup.password,
                              hintText: '••••••••',
                              prefixIcon: Icons.lock_outline,
                              isPassword: true,
                              validator: Validations.validatePassword,
                              controller: passwordController,
                            ),
                            SizedBox(height: 20 * scale),
                            CustomTextField(
                              labelText: t.signup.confirmPassword,
                              hintText: '••••••••',
                              prefixIcon: Icons.lock_outline,
                              isPassword: true,
                              validator: (value, t) =>
                                  Validations.validateConfirmPassword(
                                value,
                                passwordController.text,
                                t,
                              ),
                              controller: confirmPasswordController,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10 * scale),

                      // Terms and Conditions Checkbox
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8 * scale,
                          vertical: 8 * scale,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Custom Checkbox
                            SizedBox(
                              width: 20 * scale,
                              height: 20 * scale,
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(6),
                                  onTap: () {
                                    agreedToTerms.value = !agreedToTerms.value;
                                  },
                                  child: Container(
                                    width: 16 * scale,
                                    height: 16 * scale,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: agreedToTerms.value
                                            ? colors.primary
                                            : colors.textSecondary,
                                        width: 2,
                                      ),
                                      color: agreedToTerms.value
                                          ? colors.primary
                                          : Colors.transparent,
                                    ),
                                    child: agreedToTerms.value
                                        ? Icon(
                                            Icons.check_rounded,
                                            size: 16 * scale,
                                            color: colors.surface,
                                          )
                                        : null,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12 * scale),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    t.signup.agreeTerms,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: colors.textPrimary,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(height: 4 * scale),
                                  GestureDetector(
                                    onTap: () {},
                                    child: Text(
                                      t.signup.termsAndPrivacy,
                                      style:
                                          theme.textTheme.bodySmall?.copyWith(
                                        color: colors.primary,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20 * scale),

                      // Sign Up Button
                      isLoading.value
                          ? const Center(child: CustomLoadingIndicator())
                          : ElevatedButton(
                              onPressed: agreedToTerms.value ? onSubmit : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: agreedToTerms.value
                                    ? AppColors.primary
                                    : AppColors.textHint,
                                foregroundColor: AppColors.surfaceLight,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                padding: EdgeInsets.symmetric(
                                  vertical: 16 * scale,
                                ),
                                elevation: agreedToTerms.value ? 2 : 0,
                              ),
                              child: Text(
                                t.signup.btnName,
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: AppColors.surfaceLight,
                                ),
                              ),
                            ),
                      SizedBox(height: 24 * scale),

                      // Sign In Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            t.signup.haveAccount,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.textSecondary,
                            ),
                          ),
                          TextButton(
                            onPressed: () => context.push(RoutePaths.login),
                            style: TextButton.styleFrom(
                              foregroundColor: AppColors.primary,
                            ),
                            child: Text(
                              t.signup.signIn,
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
}
