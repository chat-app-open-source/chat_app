// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignupResponse _$SignupResponseFromJson(Map<String, dynamic> json) =>
    _SignupResponse(
      status: json['status'] as String,
      statusCode: (json['statusCode'] as num).toInt(),
      message: json['message'] as String,
      data: SignupResponseData.fromJson(json['data'] as Map<String, dynamic>),
      meta: json['meta'] as Map<String, dynamic>,
      timestamp: json['timestamp'] as String,
    );

Map<String, dynamic> _$SignupResponseToJson(_SignupResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'statusCode': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
      'meta': instance.meta,
      'timestamp': instance.timestamp,
    };

_SignupResponseData _$SignupResponseDataFromJson(Map<String, dynamic> json) =>
    _SignupResponseData(
      user: SignupUser.fromJson(json['user'] as Map<String, dynamic>),
      otpSent: json['otpSent'] as bool,
    );

Map<String, dynamic> _$SignupResponseDataToJson(_SignupResponseData instance) =>
    <String, dynamic>{
      'user': instance.user,
      'otpSent': instance.otpSent,
    };

_SignupUser _$SignupUserFromJson(Map<String, dynamic> json) => _SignupUser(
      id: json['id'] as String,
      email: json['email'] as String,
      username: json['username'] as String,
    );

Map<String, dynamic> _$SignupUserToJson(_SignupUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'username': instance.username,
    };
