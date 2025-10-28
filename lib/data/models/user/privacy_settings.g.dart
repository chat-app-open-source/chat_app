// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'privacy_settings.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class PrivacySettingsAdapter extends TypeAdapter<PrivacySettings> {
  @override
  final int typeId = 1;

  @override
  PrivacySettings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PrivacySettings(
      lastSeen: fields[1] as String,
      profilePhoto: fields[2] as String,
      status: fields[3] as String,
      readReceipts: fields[4] as bool,
      typingIndicators: fields[5] as bool,
      onlineStatus: fields[6] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, PrivacySettings obj) {
    writer
      ..writeByte(6)
      ..writeByte(1)
      ..write(obj.lastSeen)
      ..writeByte(2)
      ..write(obj.profilePhoto)
      ..writeByte(3)
      ..write(obj.status)
      ..writeByte(4)
      ..write(obj.readReceipts)
      ..writeByte(5)
      ..write(obj.typingIndicators)
      ..writeByte(6)
      ..write(obj.onlineStatus);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrivacySettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PrivacySettings _$PrivacySettingsFromJson(Map<String, dynamic> json) =>
    _PrivacySettings(
      lastSeen: json['lastSeen'] as String? ?? 'everyone',
      profilePhoto: json['profilePhoto'] as String? ?? 'everyone',
      status: json['status'] as String? ?? 'everyone',
      readReceipts: json['readReceipts'] as bool? ?? true,
      typingIndicators: json['typingIndicators'] as bool? ?? true,
      onlineStatus: json['onlineStatus'] as bool? ?? true,
    );

Map<String, dynamic> _$PrivacySettingsToJson(_PrivacySettings instance) =>
    <String, dynamic>{
      'lastSeen': instance.lastSeen,
      'profilePhoto': instance.profilePhoto,
      'status': instance.status,
      'readReceipts': instance.readReceipts,
      'typingIndicators': instance.typingIndicators,
      'onlineStatus': instance.onlineStatus,
    };
