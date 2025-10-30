import 'package:freezed_annotation/freezed_annotation.dart';

part 'resend_otp_request.freezed.dart';
part 'resend_otp_request.g.dart';

@freezed
abstract class ResendOTPRequest with _$ResendOTPRequest {
  const factory ResendOTPRequest({
    required String email,
    required String otpType,
  }) = _ResendOTPRequest;

  factory ResendOTPRequest.fromJson(Map<String, dynamic> json) =>
      _$ResendOTPRequestFromJson(json);
}
