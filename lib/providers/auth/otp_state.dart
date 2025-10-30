import 'package:freezed_annotation/freezed_annotation.dart';

part 'otp_state.freezed.dart';

@freezed
abstract class OTPState with _$OTPState {
  const factory OTPState({
    @Default('') String email,
    @Default('') String otp,
    @Default('') String password,
    @Default([]) List<String> deviceTokens,
    @Default(false) bool isLoading,
    @Default(false) bool isVerified,
    String? error,
    int? resendCooldown,
  }) = _OTPState;

  const OTPState._();

  bool get canVerify => otp.length == 6 && !isLoading;
  bool get canResend => resendCooldown == 0 && !isLoading;
}
