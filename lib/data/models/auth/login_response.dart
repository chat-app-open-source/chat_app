import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_response.freezed.dart';
part 'login_response.g.dart';

@freezed
abstract class LoginResponse with _$LoginResponse {
  const factory LoginResponse({
    required String status,
    required int statusCode,
    required String message,
    required LoginResponseData data,
    required Map<String, dynamic> meta,
    required String timestamp,
  }) = _LoginResponse;

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}

@freezed
abstract class LoginResponseData with _$LoginResponseData {
  const factory LoginResponseData({
    required LoginUser user,
    required LoginTokens tokens,
    required String sessionId,
  }) = _LoginResponseData;

  factory LoginResponseData.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseDataFromJson(json);
}

@freezed
abstract class LoginUser with _$LoginUser {
  const factory LoginUser({
    required String id,
    required String email,
    required String username,
  }) = _LoginUser;

  factory LoginUser.fromJson(Map<String, dynamic> json) =>
      _$LoginUserFromJson(json);
}

@freezed
abstract class LoginTokens with _$LoginTokens {
  const factory LoginTokens({
    required String accessToken,
    required String refreshToken,
  }) = _LoginTokens;

  factory LoginTokens.fromJson(Map<String, dynamic> json) =>
      _$LoginTokensFromJson(json);
}
