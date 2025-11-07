// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'encryption_settings.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class EncryptionSettingsAdapter extends TypeAdapter<EncryptionSettings> {
  @override
  final int typeId = 4;

  @override
  EncryptionSettings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return EncryptionSettings(
      algorithm: fields[1] as String,
      keyRotationInterval: fields[2] as int,
      lastKeyRotation: fields[3] as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, EncryptionSettings obj) {
    writer
      ..writeByte(3)
      ..writeByte(1)
      ..write(obj.algorithm)
      ..writeByte(2)
      ..write(obj.keyRotationInterval)
      ..writeByte(3)
      ..write(obj.lastKeyRotation);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EncryptionSettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EncryptionSettings _$EncryptionSettingsFromJson(Map<String, dynamic> json) =>
    _EncryptionSettings(
      algorithm: json['algorithm'] as String? ?? 'x25519-xsalsa20-poly1305',
      keyRotationInterval:
          (json['keyRotationInterval'] as num?)?.toInt() ?? 2592000000,
      lastKeyRotation: const Iso8601DateTimeConverter()
          .fromJson(json['lastKeyRotation'] as String),
    );

Map<String, dynamic> _$EncryptionSettingsToJson(_EncryptionSettings instance) =>
    <String, dynamic>{
      'algorithm': instance.algorithm,
      'keyRotationInterval': instance.keyRotationInterval,
      'lastKeyRotation':
          const Iso8601DateTimeConverter().toJson(instance.lastKeyRotation),
    };
