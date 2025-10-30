import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/models/models.dart';
import '../../repositories/repositories.dart';
import '../providers.dart';

part 'otp_provider.g.dart';

@Riverpod(keepAlive: true)
class OTPNotifier extends _$OTPNotifier {
  late AuthRepository _authRepo;

  @override
  OTPState build() {
    _authRepo = ref.read(authRepositoryProvider);
    return const OTPState();
  }

  void initializeOTP({
    required String email,
    required String password,
    required List<String> deviceTokens,
  }) {
    state = state.copyWith(
      email: email,
      password: password,
      deviceTokens: deviceTokens,
    );
  }

  void updateOTP(String otp) {
    state = state.copyWith(otp: otp);
  }

  Future<void> verifyOTP() async {
    if (state.otp.length != 6) {
      state = state.copyWith(error: 'Please enter a valid 6-digit OTP');
      return;
    }

    state = state.copyWith(isLoading: true, error: null);

    try {
      final request = OTPRequest(email: state.email, otp: state.otp);
      await _authRepo.verifyOTP(request);

      // OTP verified successfully - auto login
      await _autoLoginAfterVerification();
    } on APIErrorResponse catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: error.message,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: 'OTP verification failed: ${error.toString()}',
      );
    }
  }

  Future<void> resendOTP() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final request = ResendOTPRequest(
        email: state.email,
        otpType: 'email_verification',
      );
      await _authRepo.resetOTP(request);

      // Start cooldown timer
      _startResendCooldown();

      state = state.copyWith(isLoading: false);
    } on APIErrorResponse catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: error.message,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to resend OTP: ${error.toString()}',
      );
    }
  }

  Future<void> _autoLoginAfterVerification() async {
    try {
      final authNotifier = ref.read(authNotifierProvider.notifier);
      await authNotifier.autoLoginAfterOTP(
        email: state.email,
        password: state.password,
        deviceTokens: state.deviceTokens,
      );

      state = state.copyWith(isLoading: false, isVerified: true);
    } on APIErrorResponse catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: 'OTP verified but login failed: ${error.message}',
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: 'OTP verified but login failed: ${error.toString()}',
      );
    }
  }

  void _startResendCooldown() {
    state = state.copyWith(resendCooldown: 60);

    // Timer to update cooldown
    Future.delayed(const Duration(seconds: 1), () {
      if (state.resendCooldown! > 0) {
        state = state.copyWith(resendCooldown: state.resendCooldown! - 1);
        _startResendCooldown();
      }
    });
  }
}
