// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_token.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DeviceTokenAdapter extends TypeAdapter<DeviceToken> {
  @override
  final int typeId = 7;

  @override
  DeviceToken read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DeviceToken(
      token: fields[1] as String,
      platform: fields[2] as String,
      createdAt: fields[3] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, DeviceToken obj) {
    writer
      ..writeByte(3)
      ..writeByte(1)
      ..write(obj.token)
      ..writeByte(2)
      ..write(obj.platform)
      ..writeByte(3)
      ..write(obj.createdAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeviceTokenAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeviceToken _$DeviceTokenFromJson(Map<String, dynamic> json) => _DeviceToken(
      token: json['token'] as String,
      platform: json['platform'] as String,
      createdAt: const Iso8601DateTimeConverter()
          .fromJson(json['createdAt'] as String),
    );

Map<String, dynamic> _$DeviceTokenToJson(_DeviceToken instance) =>
    <String, dynamic>{
      'token': instance.token,
      'platform': instance.platform,
      'createdAt': const Iso8601DateTimeConverter().toJson(instance.createdAt),
    };
