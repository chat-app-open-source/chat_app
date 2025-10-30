import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/models/models.dart';
import '../../core/utils/utils.dart';
import '../../repositories/repositories.dart';
import 'signup_state.dart';

part 'signup_provider.g.dart';

@Riverpod(keepAlive: true)
class SignupNotifier extends _$SignupNotifier {
  late AuthRepository _authRepo;

  @override
  SignupState build() {
    _authRepo = ref.read(authRepositoryProvider);
    return const SignupState();
  }

  void updateBasicInfo(String firstName, String lastName) {
    final currentRequest = state.request;
    final generatedUsername = _generateUsername(firstName, lastName);

    state = state.copyWith(
      request: (currentRequest ??
              SignupRequest(
                firstName: firstName,
                lastName: lastName,
                email: '',
                password: '',
                username: generatedUsername,
                dateOfBirth: DateTime.now(),
                gender: '',
                language: state.language,
                country: state.country,
              ))
          .copyWith(
        firstName: firstName,
        lastName: lastName,
        username: generatedUsername,
      ),
    );
  }

  void updateAccountInfo(String email, String password) {
    final currentRequest = state.request;
    if (currentRequest == null) return;

    state = state.copyWith(
      request: currentRequest.copyWith(
        email: email,
        password: password,
      ),
    );
  }

  void updatePersonalInfo({
    DateTime? dateOfBirth,
    String? gender,
  }) {
    final currentRequest = state.request;
    if (currentRequest == null) return;

    state = state.copyWith(
      request: currentRequest.copyWith(
        dateOfBirth: dateOfBirth ?? currentRequest.dateOfBirth,
        gender: gender ?? currentRequest.gender,
      ),
    );
  }

  void toggleAgreedToTerms() {
    state = state.copyWith(agreedToTerms: !state.agreedToTerms);
  }

  void nextStep() {
    if (state.currentStep < 3) {
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void previousStep() {
    if (state.currentStep > 0) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }

  void resetSignup() {
    state = const SignupState();
  }

  Future<void> submitSignup() async {
    if (state.request == null) {
      state = state.copyWith(error: 'Please fill all required fields');
      return;
    }

    // Additional validation before submission
    final request = state.request!;
    if (request.firstName.isEmpty ||
        request.lastName.isEmpty ||
        request.email.isEmpty ||
        request.password.isEmpty ||
        request.gender.isEmpty) {
      state = state.copyWith(error: 'Please complete all required fields');
      return;
    }

    state = state.copyWith(isLoading: true, error: null);

    try {
      final response = await _authRepo.signUp(state.request!);

      logger
        ..i('Signup response: $response')
        ..i('Signup successful for: ${state.request!.email}');

      state = state.copyWith(isLoading: false);

      // Print OTP for testing (since we're using mock data)
      logger.i('Mock OTP for ${state.request!.email}: 123456');
    } on APIErrorResponse catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: error.message,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: 'Signup failed: ${error.toString()}',
      );
    }
  }

  Map<String, dynamic> getSignupDataForOTP() {
    final request = state.request;
    if (request == null) {
      throw Exception('No signup data available');
    }

    return {
      'email': request.email,
      'password': request.password,
      'deviceTokens': ['mock_device_token'],
    };
  }

  String _generateUsername(String firstName, String lastName) {
    final cleanFirstName =
        firstName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    final cleanLastName =
        lastName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

    if (cleanFirstName.isEmpty && cleanLastName.isEmpty) {
      return '';
    } else if (cleanFirstName.isEmpty) {
      return cleanLastName;
    } else if (cleanLastName.isEmpty) {
      return cleanFirstName;
    } else {
      return '$cleanFirstName.$cleanLastName';
    }
  }
}
