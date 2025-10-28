// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'no_api_response.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class NoApiResponseAdapter extends TypeAdapter<NoApiResponse> {
  @override
  final int typeId = 10;

  @override
  NoApiResponse read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return NoApiResponse(
      isConnected: fields[1] as bool,
      message: fields[2] as String,
      timestamp: fields[3] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, NoApiResponse obj) {
    writer
      ..writeByte(3)
      ..writeByte(1)
      ..write(obj.isConnected)
      ..writeByte(2)
      ..write(obj.message)
      ..writeByte(3)
      ..write(obj.timestamp);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NoApiResponseAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoApiResponse _$NoApiResponseFromJson(Map<String, dynamic> json) =>
    _NoApiResponse(
      isConnected: json['isConnected'] as bool? ?? false,
      message: json['message'] as String? ?? 'No internet connection',
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$NoApiResponseToJson(_NoApiResponse instance) =>
    <String, dynamic>{
      'isConnected': instance.isConnected,
      'message': instance.message,
      'timestamp': instance.timestamp?.toIso8601String(),
    };
