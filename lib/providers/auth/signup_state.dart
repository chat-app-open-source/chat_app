import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/models/models.dart';

part 'signup_state.freezed.dart';

@freezed
abstract class SignupState with _$SignupState {
  const factory SignupState({
    @Default(0) int currentStep,
    @Default(false) bool isLoading,
    @Default(false) bool agreedToTerms,
    String? error,
    SignupRequest? request,
    @Default('en') String language,
    @Default('US') String country,
  }) = _SignupState;

  const SignupState._();

  bool get isLastStep => currentStep == 3;
  bool get canProceedToNextStep => !isLoading && error == null;
  bool get canSubmit => agreedToTerms && !isLoading && error == null;
}
