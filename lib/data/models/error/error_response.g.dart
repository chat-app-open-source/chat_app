// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_APIErrorResponse _$APIErrorResponseFromJson(Map<String, dynamic> json) =>
    _APIErrorResponse(
      status: json['status'] as String,
      statusCode: (json['statusCode'] as num).toInt(),
      message: json['message'] as String,
      details: json['details'],
      meta: json['meta'] as Map<String, dynamic>,
      timestamp: json['timestamp'] as String,
    );

Map<String, dynamic> _$APIErrorResponseToJson(_APIErrorResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'statusCode': instance.statusCode,
      'message': instance.message,
      'details': instance.details,
      'meta': instance.meta,
      'timestamp': instance.timestamp,
    };
