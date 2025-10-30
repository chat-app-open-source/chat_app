import 'package:freezed_annotation/freezed_annotation.dart';

part 'otp_response.freezed.dart';
part 'otp_response.g.dart';

@freezed
abstract class OTPResponse with _$OTPResponse {
  const factory OTPResponse({
    required String status,
    required int statusCode,
    required String message,
    required OTPResponseData data,
    required Map<String, dynamic> meta,
    required String timestamp,
  }) = _OTPResponse;

  factory OTPResponse.fromJson(Map<String, dynamic> json) =>
      _$OTPResponseFromJson(json);
}

@freezed
abstract class OTPResponseData with _$OTPResponseData {
  const factory OTPResponseData({
    required OTPUser user,
  }) = _OTPResponseData;

  factory OTPResponseData.fromJson(Map<String, dynamic> json) =>
      _$OTPResponseDataFromJson(json);
}

@freezed
abstract class OTPUser with _$OTPUser {
  const factory OTPUser({
    required String id,
    required String email,
    required String username,
  }) = _OTPUser;

  factory OTPUser.fromJson(Map<String, dynamic> json) =>
      _$OTPUserFromJson(json);
}
