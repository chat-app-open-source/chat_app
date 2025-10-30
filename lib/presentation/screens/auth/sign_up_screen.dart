import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/theme/theme.dart';
import '../../../i18n/strings.g.dart';
import '../../../providers/providers.dart';
import '../../routes/routes.dart';
import '../../widgets/widgets.dart';
import 'widgets/account_info_step.dart';
import 'widgets/basic_info_step.dart';
import 'widgets/personal_info_step.dart';
import 'widgets/terms_step.dart';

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
    final viewInsets = MediaQuery.of(context).viewInsets;
    final isKeyboardVisible = viewInsets.bottom > 0;

    final initialSize = isKeyboardVisible ? 0.80 : 0.88;
    final minSize = isKeyboardVisible ? 0.80 : 0.88;
    final maxSize = isKeyboardVisible ? 0.80 : 0.88;
    final bottomSheetHeight = useState(screenHeight * 0.86);
    final scrollController = useScrollController();
    final isScrolled = useState(false);
    final sigmaValue = useState<double>(1.0);

    final signupState = ref.watch(signupNotifierProvider);
    final signupNotifier = ref.read(signupNotifierProvider.notifier);
    final otpNotifier = ref.read(oTPNotifierProvider.notifier);

    // Use a flag to track if we should navigate to OTP
    final shouldNavigateToOTP = useState(false);

    // Form keys for each step to enable validation (only for steps 0-2)
    final formKeys = useMemoized(() => [
          GlobalKey<FormState>(), // Step 0: Basic Info
          GlobalKey<FormState>(), // Step 1: Account Info
          GlobalKey<FormState>(), // Step 2: Personal Info
          // Step 3: Terms & Conditions doesn't need a form key
        ]);

    // Step titles
    final stepTitles = [
      t.signup.basicInfo,
      t.signup.accountInfo,
      t.signup.personalInfo,
      t.signup.finalStep,
    ];

    // Handle successful signup - navigate to OTP screen
    useEffect(() {
      if (shouldNavigateToOTP.value) {
        shouldNavigateToOTP.value = false;

        WidgetsBinding.instance.addPostFrameCallback((_) {
          try {
            // Initialize OTP screen with signup data
            final signupData = signupNotifier.getSignupDataForOTP();
            otpNotifier.initializeOTP(
              email: signupData['email'],
              password: signupData['password'],
              deviceTokens: signupData['deviceTokens'],
            );

            // Navigate to OTP screen
            context.push(RoutePaths.otp);
          } catch (error) {
            // Handle navigation errors gracefully
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Failed to navigate to OTP screen'),
                backgroundColor: AppColors.error,
              ),
            );
          }
        });
      }
      return null;
    }, [shouldNavigateToOTP.value]);

    // Handle errors
    useEffect(() {
      if (signupState.error != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(signupState.error!),
              backgroundColor: AppColors.error,
              duration: const Duration(seconds: 3),
            ),
          );
        });
      }
      return null;
    }, [signupState.error]);

    void nextStep() {
      final currentStep = signupState.currentStep;

      // For steps 0-2, validate the form
      if (currentStep <= 2) {
        final currentFormKey = formKeys[currentStep];
        if (currentFormKey.currentState?.validate() != true) {
          return; // Form validation will show errors below fields
        }
      }

      signupNotifier.nextStep();
    }

    void previousStep() {
      signupNotifier.previousStep();
    }

    // Modified submit handler that doesn't trigger navigation immediately
    Future<void> handleSubmit() async {
      // For final step (Terms & Conditions), only check terms agreement
      if (!signupState.agreedToTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(t.signup.agreeTermsRequired),
            backgroundColor: AppColors.error,
            duration: const Duration(seconds: 2),
          ),
        );
        return;
      }

      if (signupState.request == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Please complete all steps'),
            backgroundColor: AppColors.error,
            duration: const Duration(seconds: 2),
          ),
        );
        return;
      }

      await signupNotifier.submitSignup();

      // Only navigate if there's no error and we're not loading
      if (!signupState.isLoading && signupState.error == null) {
        shouldNavigateToOTP.value = true;
      }
    }

    Widget buildStepTitle() {
      final titles = [
        t.signup.basicInfo,
        t.signup.accountInfo,
        t.signup.personalInfo,
        signupState.currentStep == 3
            ? t.signup.almostThere
            : t.signup.completeProfile,
      ];

      return Column(
        children: [
          Text(
            titles[signupState.currentStep],
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          if (signupState.currentStep == 3) ...[
            SizedBox(height: 8 * scale),
            Text(
              t.signup.completeProfile,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      );
    }

    Widget buildStepContent() {
      final request = signupState.request;
      final currentStep = signupState.currentStep;

      switch (currentStep) {
        case 0:
          return Form(
            key: formKeys[0],
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: SignupBasicInfoStep(
              onInfoUpdated: signupNotifier.updateBasicInfo,
              initialFirstName: request?.firstName,
              initialLastName: request?.lastName,
            ),
          );
        case 1:
          return Form(
            key: formKeys[1],
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: SignupAccountInfoStep(
              onInfoUpdated: signupNotifier.updateAccountInfo,
              initialEmail: request?.email,
              initialPassword: request?.password,
            ),
          );
        case 2:
          return Form(
            key: formKeys[2],
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: SignupPersonalInfoStep(
              onInfoUpdated: signupNotifier.updatePersonalInfo,
              initialDateOfBirth: signupState.request?.dateOfBirth,
              initialGender: signupState.request?.gender,
            ),
          );
        case 3:
          return SignupTermsStep(
            agreedToTerms: signupState.agreedToTerms,
            onTermsToggled: signupNotifier.toggleAgreedToTerms,
          );
        default:
          return const SizedBox();
      }
    }

    Widget buildNavigationButtons() {
      final isLastStep = signupState.currentStep == 3;
      final isCreateAccountDisabled = isLastStep && !signupState.agreedToTerms;

      return Padding(
        padding: EdgeInsets.only(top: 32 * scale),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (signupState.currentStep > 0)
              TextButton(
                onPressed: previousStep,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  padding: EdgeInsets.symmetric(
                    horizontal: 24 * scale,
                    vertical: 16 * scale,
                  ),
                ),
                child: Text(
                  t.signup.previous,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            else
              const SizedBox(width: 80),
            signupState.isLoading
                ? Container(
                    width: 120 * scale,
                    height: 48 * scale,
                    alignment: Alignment.center,
                    child: CustomLoadingIndicator(
                      withScaffold: false,
                      size: 0.4,
                    ),
                  )
                : ElevatedButton(
                    onPressed: isCreateAccountDisabled
                        ? null
                        : (isLastStep ? handleSubmit : nextStep),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isCreateAccountDisabled
                          ? colors.textHint
                          : AppColors.primary,
                      foregroundColor: AppColors.surfaceLight,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: 16 * scale,
                        horizontal: 24 * scale,
                      ),
                      elevation: 2,
                    ),
                    child: Text(
                      isLastStep ? t.signup.createAccount : t.signup.next,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: AppColors.surfaceLight,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
          ],
        ),
      );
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
          CustomSliverBottomSheet(
            scrollController: scrollController,
            bottomSheetHeightNotifier: bottomSheetHeight,
            sigmaValueNotifier: sigmaValue,
            initialChildSize: initialSize,
            minChildSize: minSize,
            maxChildSize: maxSize,
            screenHeight: screenHeight,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 10 * scale),
                  CustomSliverHeader(
                    subtitle: t.signup.subtitle,
                    scrollController: scrollController,
                    isScrolledNotifier: isScrolled,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24 * scale),
                    child: StepIndicator(
                      currentStep: signupState.currentStep,
                      totalSteps: 4,
                      stepTitles: stepTitles,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24 * scale),
                    child: buildStepTitle(),
                  ),
                  SizedBox(height: 32 * scale),
                  Container(
                    constraints: BoxConstraints(
                      minHeight: MediaQuery.of(context).size.height * 0.4,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24 * scale),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          buildStepContent(),
                          buildNavigationButtons(),
                          SizedBox(height: 20 * scale),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).padding.bottom + 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
