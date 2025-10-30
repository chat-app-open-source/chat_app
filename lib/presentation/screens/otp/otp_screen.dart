import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:otp_input/otp_input.dart';

import '../../../core/theme/theme.dart';
import '../../../i18n/strings.g.dart';
import '../../../providers/providers.dart';
import '../../routes/routes.dart';
import '../../widgets/widgets.dart';

class OTPScreen extends HookConsumerWidget {
  const OTPScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Translations.of(context);
    final theme = Theme.of(context);
    final colors = AppTheme.getColors(context);
    final scale = AppTheme.getScaleFactor(context);

    final otpState = ref.watch(oTPNotifierProvider);
    final otpNotifier = ref.read(oTPNotifierProvider.notifier);
    final authState = ref.watch(authNotifierProvider);

    // Auto navigate on success
    useEffect(() {
      if ((otpState.isVerified || authState.isAuthenticated) &&
          context.mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(t.otp.success),
                backgroundColor: AppColors.success),
          );
          context.go(RoutePaths.homePath);
        });
      }
      return null;
    }, [otpState.isVerified, authState.isAuthenticated]);

    // Show error
    useEffect(() {
      if (otpState.error != null && context.mounted) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text(otpState.error!),
                backgroundColor: AppColors.error),
          );
        });
      }
      return null;
    }, [otpState.error]);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(t.common.verify),
      ),
      body: Padding(
        padding: EdgeInsets.all(24 * scale),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t.otp.title,
              style: theme.textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 8 * scale),
            Text(
              '${t.otp.subtitle} ${otpState.email}',
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: colors.textSecondary),
            ),
            SizedBox(height: 40 * scale),

            Center(
              child: Theme(
                data: Theme.of(context).copyWith(
                  textTheme: TextTheme(
                    titleLarge: TextStyle(
                      fontSize: 20 * scale,
                      fontWeight: FontWeight.w600,
                      color: colors.textPrimary,
                    ),
                  ),
                  inputDecorationTheme: InputDecorationTheme(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                          color: colors.textSecondary.withOpacity(0.3)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: colors.primary, width: 2),
                    ),
                    filled: true,
                    fillColor: colors.card.withOpacity(0.1),
                  ),
                ),
                child: OtpInputField(
                  otpInputFieldCount: 6,
                  width: 0.12, // 12% of screen width per box
                  onOtpEntered: (otp) {
                    otpNotifier.updateOTP(otp);
                    if (otp.length == 6) {
                      otpNotifier.verifyOTP();
                    }
                  },
                ),
              ),
            ),

            SizedBox(height: 32 * scale),

            // Resend OTP
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(t.otp.didNotReceive, style: theme.textTheme.bodyMedium),
                  SizedBox(width: 8 * scale),
                  otpState.resendCooldown != null &&
                          otpState.resendCooldown! > 0
                      ? Text(
                          '${t.otp.resendIn} ${otpState.resendCooldown}s',
                          style: TextStyle(
                            color: colors.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 14 * scale,
                          ),
                        )
                      : TextButton(
                          onPressed:
                              otpState.canResend ? otpNotifier.resendOTP : null,
                          child: Text(
                            t.otp.resend,
                            style: TextStyle(
                              color: colors.primary,
                              fontWeight: FontWeight.w600,
                              fontSize: 14 * scale,
                            ),
                          ),
                        ),
                ],
              ),
            ),

            SizedBox(height: 40 * scale),

            // Verify Button (Only show if not auto-submitted)
            if (!otpState.isLoading && otpState.otp.length != 6)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: otpState.canVerify ? otpNotifier.verifyOTP : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.surfaceLight,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    padding: EdgeInsets.symmetric(vertical: 16 * scale),
                    elevation: 2,
                  ),
                  child: Text(
                    t.otp.verify,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),

            // Loading
            if (otpState.isLoading)
              const Center(child: CustomLoadingIndicator(size: 0.6)),

            const Spacer(),

            // Back to Signup
            Center(
              child: TextButton(
                onPressed: () => context.go(RoutePaths.register),
                child: Text(
                  t.otp.backToSignup,
                  style: TextStyle(color: colors.primary, fontSize: 14 * scale),
                ),
              ),
            ),

            SizedBox(height: MediaQuery.paddingOf(context).bottom + 20),
          ],
        ),
      ),
    );
  }
}
