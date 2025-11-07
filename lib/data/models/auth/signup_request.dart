import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup_request.freezed.dart';
part 'signup_request.g.dart';

@freezed
abstract class SignupRequest with _$SignupRequest {
  const factory SignupRequest({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String username,
    @Default('') String phoneNumber,
    required DateTime dateOfBirth,
    required String gender,
    @Default('en') String language,
    @Default('US') String country,
  }) = _SignupRequest;

  factory SignupRequest.fromJson(Map<String, dynamic> json) =>
      _$SignupRequestFromJson(json);
}
