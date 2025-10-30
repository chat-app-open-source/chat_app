import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_response.freezed.dart';
part 'signup_response.g.dart';

@freezed
abstract class SignupResponse with _$SignupResponse {
  const factory SignupResponse({
    required String status,
    required int statusCode,
    required String message,
    required SignupResponseData data,
    required Map<String, dynamic> meta,
    required String timestamp,
  }) = _SignupResponse;

  factory SignupResponse.fromJson(Map<String, dynamic> json) =>
      _$SignupResponseFromJson(json);
}

@freezed
abstract class SignupResponseData with _$SignupResponseData {
  const factory SignupResponseData({
    required SignupUser user,
    required bool otpSent,
  }) = _SignupResponseData;

  factory SignupResponseData.fromJson(Map<String, dynamic> json) =>
      _$SignupResponseDataFromJson(json);
}

@freezed
abstract class SignupUser with _$SignupUser {
  const factory SignupUser({
    required String id,
    required String email,
    required String username,
  }) = _SignupUser;

  factory SignupUser.fromJson(Map<String, dynamic> json) =>
      _$SignupUserFromJson(json);
}
