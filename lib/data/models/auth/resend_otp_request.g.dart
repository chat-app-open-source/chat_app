// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resend_otp_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ResendOTPRequest _$ResendOTPRequestFromJson(Map<String, dynamic> json) =>
    _ResendOTPRequest(
      email: json['email'] as String,
      otpType: json['otpType'] as String,
    );

Map<String, dynamic> _$ResendOTPRequestToJson(_ResendOTPRequest instance) =>
    <String, dynamic>{
      'email': instance.email,
      'otpType': instance.otpType,
    };
