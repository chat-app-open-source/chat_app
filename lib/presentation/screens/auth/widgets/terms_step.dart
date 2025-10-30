import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/theme/theme.dart';
import '../../../../i18n/strings.g.dart';
import '../../../routes/routes.dart';

class SignupTermsStep extends ConsumerWidget {
  final bool agreedToTerms;
  final VoidCallback onTermsToggled;

  const SignupTermsStep({
    super.key,
    required this.agreedToTerms,
    required this.onTermsToggled,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Translations.of(context);
    final theme = Theme.of(context);
    final colors = AppTheme.getColors(context);
    final scale = AppTheme.getScaleFactor(context);

    return Column(
      children: [
        // Terms and Conditions Agreement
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
                    onTap: onTermsToggled,
                    child: Container(
                      width: 16 * scale,
                      height: 16 * scale,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: agreedToTerms
                              ? colors.primary
                              : colors.textSecondary,
                          width: 2,
                        ),
                        color:
                            agreedToTerms ? colors.primary : Colors.transparent,
                      ),
                      child: agreedToTerms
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
                      onTap: () {
                        _showTermsAndConditions(context);
                      },
                      child: Text(
                        t.signup.termsAndPrivacy,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 32 * scale),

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
      ],
    );
  }

  void _showTermsAndConditions(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Terms and Conditions',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        content: SingleChildScrollView(
          child: Text(
            'By creating an account, you agree to our Terms of Service and Privacy Policy. '
            'You are responsible for maintaining the confidentiality of your account and password. '
            'You agree to accept responsibility for all activities that occur under your account.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
