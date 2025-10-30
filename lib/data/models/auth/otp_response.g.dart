// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OTPResponse _$OTPResponseFromJson(Map<String, dynamic> json) => _OTPResponse(
      status: json['status'] as String,
      statusCode: (json['statusCode'] as num).toInt(),
      message: json['message'] as String,
      data: OTPResponseData.fromJson(json['data'] as Map<String, dynamic>),
      meta: json['meta'] as Map<String, dynamic>,
      timestamp: json['timestamp'] as String,
    );

Map<String, dynamic> _$OTPResponseToJson(_OTPResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'statusCode': instance.statusCode,
      'message': instance.message,
      'data': instance.data,
      'meta': instance.meta,
      'timestamp': instance.timestamp,
    };

_OTPResponseData _$OTPResponseDataFromJson(Map<String, dynamic> json) =>
    _OTPResponseData(
      user: OTPUser.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OTPResponseDataToJson(_OTPResponseData instance) =>
    <String, dynamic>{
      'user': instance.user,
    };

_OTPUser _$OTPUserFromJson(Map<String, dynamic> json) => _OTPUser(
      id: json['id'] as String,
      email: json['email'] as String,
      username: json['username'] as String,
    );

Map<String, dynamic> _$OTPUserToJson(_OTPUser instance) => <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'username': instance.username,
    };
