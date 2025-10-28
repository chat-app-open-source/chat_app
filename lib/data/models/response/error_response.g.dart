// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ErrorResponseAdapter extends TypeAdapter<ErrorResponse> {
  @override
  final int typeId = 9;

  @override
  ErrorResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ErrorResponse(
      statusCode: fields[1] as int?,
      message: fields[2] as String?,
      details: fields[3] as dynamic,
      errorCode: fields[4] as String?,
      meta: (fields[5] as Map).cast<String, dynamic>(),
    );
  }

  @override
  void write(BinaryWriter writer, ErrorResponse obj) {
    writer
      ..writeByte(5)
      ..writeByte(1)
      ..write(obj.statusCode)
      ..writeByte(2)
      ..write(obj.message)
      ..writeByte(3)
      ..write(obj.details)
      ..writeByte(4)
      ..write(obj.errorCode)
      ..writeByte(5)
      ..write(obj.meta);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ErrorResponseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ErrorResponse _$ErrorResponseFromJson(Map<String, dynamic> json) =>
    _ErrorResponse(
      statusCode: (json['statusCode'] as num?)?.toInt(),
      message: json['message'] as String?,
      details: json['details'],
      errorCode: json['errorCode'] as String?,
      meta: json['meta'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ErrorResponseToJson(_ErrorResponse instance) =>
    <String, dynamic>{
      'statusCode': instance.statusCode,
      'message': instance.message,
      'details': instance.details,
      'errorCode': instance.errorCode,
      'meta': instance.meta,
    };
