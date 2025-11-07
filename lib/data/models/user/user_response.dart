import 'package:freezed_annotation/freezed_annotation.dart';

import 'user.dart';

part 'user_response.freezed.dart';
part 'user_response.g.dart';

@freezed
abstract class UserResponse with _$UserResponse {
  const factory UserResponse({
    required String status,
    required int statusCode,
    required String message,
    required UserResponseData data,
    required Map<String, dynamic> meta,
    required String timestamp,
  }) = _UserResponse;

  factory UserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserResponseFromJson(json);
}

@freezed
abstract class UserResponseData with _$UserResponseData {
  const factory UserResponseData({
    required User user,
  }) = _UserResponseData;

  factory UserResponseData.fromJson(Map<String, dynamic> json) =>
      _$UserResponseDataFromJson(json);
}
