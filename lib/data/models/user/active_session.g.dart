// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_session.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ActiveSessionAdapter extends TypeAdapter<ActiveSession> {
  @override
  final int typeId = 6;

  @override
  ActiveSession read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ActiveSession(
      sessionId: fields[1] as String,
      deviceType: fields[2] as String,
      userAgent: fields[3] as String,
      ipAddress: fields[4] as String,
      lastActivity: fields[5] as DateTime,
      createdAt: fields[6] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, ActiveSession obj) {
    writer
      ..writeByte(6)
      ..writeByte(1)
      ..write(obj.sessionId)
      ..writeByte(2)
      ..write(obj.deviceType)
      ..writeByte(3)
      ..write(obj.userAgent)
      ..writeByte(4)
      ..write(obj.ipAddress)
      ..writeByte(5)
      ..write(obj.lastActivity)
      ..writeByte(6)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ActiveSessionAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActiveSession _$ActiveSessionFromJson(Map<String, dynamic> json) =>
    _ActiveSession(
      sessionId: json['sessionId'] as String,
      deviceType: json['deviceType'] as String,
      userAgent: json['userAgent'] as String,
      ipAddress: json['ipAddress'] as String,
      lastActivity: const Iso8601DateTimeConverter()
          .fromJson(json['lastActivity'] as String),
      createdAt: const Iso8601DateTimeConverter()
          .fromJson(json['createdAt'] as String),
    );

Map<String, dynamic> _$ActiveSessionToJson(_ActiveSession instance) =>
    <String, dynamic>{
      'sessionId': instance.sessionId,
      'deviceType': instance.deviceType,
      'userAgent': instance.userAgent,
      'ipAddress': instance.ipAddress,
      'lastActivity':
          const Iso8601DateTimeConverter().toJson(instance.lastActivity),
      'createdAt': const Iso8601DateTimeConverter().toJson(instance.createdAt),
    };
