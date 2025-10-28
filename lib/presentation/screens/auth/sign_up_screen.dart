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

  String _getStepErrorMessage(int step, Translations t) {
    switch (step) {
      case 0:
        return '${t.signup.firstName} ${t.validation.required.toLowerCase()} ${t.signup.lastName} ${t.validation.required.toLowerCase()}';
      case 1:
        return '${t.signup.email} ${t.validation.required.toLowerCase()} ${t.signup.password} ${t.validation.required.toLowerCase()}';
      case 2:
        return '${t.signup.username} ${t.validation.required.toLowerCase()} ${t.signup.dateOfBirth} ${t.validation.required.toLowerCase()} ${t.signup.gender} ${t.validation.required.toLowerCase()}';
      case 3:
        return t.signup.agreeTermsRequired;
      default:
        return t.validation.required;
    }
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

    // Multi-step form state
    final currentStep = useState(0);
    final totalSteps = 4;
    final formKey = useMemoized(() => GlobalKey<FormState>());
    final stepValidation = useState<List<bool>>(List.filled(totalSteps, false));

    // Form controllers
    final firstNameController = useTextEditingController();
    final lastNameController = useTextEditingController();
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final confirmPasswordController = useTextEditingController();
    final usernameController = useTextEditingController();
    final phoneNumberController = useTextEditingController();

    // Other form state
    final selectedGender = useState<String?>(null);
    final selectedDate = useState<DateTime?>(null);
    final agreedToTerms = useState(false);
    final isLoading = useState(false);

    // Step titles
    final stepTitles = [
      t.signup.basicInfo,
      t.signup.accountInfo,
      t.signup.personalInfo,
      t.signup.finalStep,
    ];

    // Auto-generate username from first and last name
    useEffect(() {
      void generateUsername() {
        final firstName = firstNameController.text.trim();
        final lastName = lastNameController.text.trim();

        if (firstName.isNotEmpty && lastName.isNotEmpty) {
          final username =
              '${firstName.toLowerCase()}.${lastName.toLowerCase()}'
                  .replaceAll(RegExp(r'[^a-z0-9.]'), '');
          usernameController.text = username;
        }
      }

      firstNameController.addListener(generateUsername);
      lastNameController.addListener(generateUsername);

      return () {
        firstNameController.removeListener(generateUsername);
        lastNameController.removeListener(generateUsername);
      };
    }, []);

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

    void validateCurrentStep() {
      final isValid = formKey.currentState!.validate();
      stepValidation.value = List.from(stepValidation.value)
        ..[currentStep.value] = isValid;
    }

    void nextStep() {
      validateCurrentStep();

      if (stepValidation.value[currentStep.value]) {
        if (currentStep.value < totalSteps - 1) {
          currentStep.value++;
        } else {
          onSubmit();
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_getStepErrorMessage(currentStep.value, t)),
            backgroundColor: AppColors.error,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }

    void previousStep() {
      if (currentStep.value > 0) {
        currentStep.value--;
      }
    }

    Widget buildStepTitle() {
      final titles = [
        t.signup.basicInfo,
        t.signup.accountInfo,
        t.signup.personalInfo,
        currentStep.value == totalSteps - 1
            ? t.signup.almostThere
            : t.signup.completeProfile,
      ];

      return Column(
        children: [
          Text(
            titles[currentStep.value],
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          if (currentStep.value == totalSteps - 1) ...[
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

    List<Widget> buildStepContent() {
      switch (currentStep.value) {
        case 0: // Basic Information
          return [
            CustomTextField(
              labelText: t.signup.firstName,
              hintText: 'John',
              prefixIcon: Icons.person_outline,
              validator: Validations.validateName,
              controller: firstNameController,
              autofocus: true,
              onChanged: (_) => validateCurrentStep(),
            ),
            SizedBox(height: 20 * scale),
            CustomTextField(
              labelText: t.signup.lastName,
              hintText: 'Doe',
              prefixIcon: Icons.person_outline,
              validator: Validations.validateName,
              controller: lastNameController,
              onChanged: (_) => validateCurrentStep(),
            ),
          ];

        case 1: // Account Information
          return [
            CustomTextField(
              labelText: t.signup.email,
              hintText: 'your@email.com',
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: Validations.validateEmail,
              controller: emailController,
              autofocus: true,
              onChanged: (_) => validateCurrentStep(),
            ),
            SizedBox(height: 20 * scale),
            CustomTextField(
              labelText: t.signup.password,
              hintText: '••••••••',
              prefixIcon: Icons.lock_outline,
              isPassword: true,
              validator: Validations.validatePassword,
              controller: passwordController,
              onChanged: (_) => validateCurrentStep(),
            ),
            SizedBox(height: 20 * scale),
            CustomTextField(
              labelText: t.signup.confirmPassword,
              hintText: '••••••••',
              prefixIcon: Icons.lock_outline,
              isPassword: true,
              validator: (value, t) => Validations.validateConfirmPassword(
                value,
                passwordController.text,
                t,
              ),
              controller: confirmPasswordController,
              onChanged: (_) => validateCurrentStep(),
            ),
          ];

        case 2: // Personal Information
          return [
            CustomTextField(
              labelText: t.signup.username,
              hintText: 'johndoe',
              prefixIcon: Icons.alternate_email_rounded,
              validator: Validations.validateUsername,
              controller: usernameController,
              autofocus: true,
              onChanged: (_) => validateCurrentStep(),
            ),
            SizedBox(height: 20 * scale),
            CustomTextField(
              labelText: t.signup.phoneNumber,
              hintText: '+959123456789',
              prefixIcon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
              validator: Validations.validatePhoneNumber,
              controller: phoneNumberController,
            ),
            SizedBox(height: 20 * scale),
            CustomDateField(
              labelText: t.signup.dateOfBirth,
              hintText: 'DD/MM/YYYY',
              selectedDate: selectedDate.value,
              onDateSelected: (date) {
                selectedDate.value = date;
                validateCurrentStep();
              },
              validator: (value) {
                if (value == null) {
                  return t.validation.required;
                }
                return null;
              },
            ),
            SizedBox(height: 20 * scale),
            CustomDropdownField<String>(
              labelText: t.signup.gender,
              hintText: t.common.select,
              prefixIcon: Icons.person_outline,
              value: selectedGender.value,
              items: [
                DropdownMenuItem(
                  value: 'male',
                  child: Text(t.common.male),
                ),
                DropdownMenuItem(
                  value: 'female',
                  child: Text(t.common.female),
                ),
                DropdownMenuItem(
                  value: 'other',
                  child: Text(t.common.other),
                ),
              ],
              onChanged: (value) {
                selectedGender.value = value;
                validateCurrentStep();
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return t.validation.required;
                }
                return null;
              },
            ),
          ];

        case 3: // Final Step - Terms & Conditions
          return [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 8 * scale,
                vertical: 8 * scale,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                          onTap: () {
                            // TODO: Show terms and conditions
                          },
                          child: Text(
                            t.signup.termsAndPrivacy,
                            style: theme.textTheme.bodySmall?.copyWith(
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
          ];

        default:
          return [];
      }
    }

    Widget buildNavigationButtons() {
      final isLastStep = currentStep.value == totalSteps - 1;
      final isCreateAccountDisabled = isLastStep && !agreedToTerms.value;

      return Padding(
        padding: EdgeInsets.only(top: 32 * scale),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (currentStep.value > 0)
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

            // FIXED: Use Container with fixed size for loading indicator
            isLoading.value
                ? Container(
                    width: 120 * scale, // Fixed width
                    height: 48 * scale, // Fixed height
                    alignment: Alignment.center,
                    child: CustomLoadingIndicator(
                      withScaffold: false, // Important: set to false
                      size: 0.4,
                    ),
                  )
                : ElevatedButton(
                    onPressed: isCreateAccountDisabled ? null : nextStep,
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
                      currentStep: currentStep.value,
                      totalSteps: totalSteps,
                      stepTitles: stepTitles,
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24 * scale),
                    child: buildStepTitle(),
                  ),

                  SizedBox(height: 32 * scale),

                  // FIXED: Removed Expanded and wrapped in Container with proper constraints
                  Container(
                    constraints: BoxConstraints(
                      minHeight: MediaQuery.of(context).size.height * 0.4,
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24 * scale),
                      child: Form(
                        key: formKey,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ...buildStepContent(),
                            buildNavigationButtons(),
                            SizedBox(height: 20 * scale), // Added extra spacing
                          ],
                        ),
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
