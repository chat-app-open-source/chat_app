// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_settings.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class NotificationSettingsAdapter extends TypeAdapter<NotificationSettings> {
  @override
  final int typeId = 2;

  @override
  NotificationSettings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return NotificationSettings(
      messages: fields[1] as bool,
      groupMessages: fields[2] as bool,
      calls: fields[3] as bool,
      mentions: fields[4] as bool,
      sound: fields[5] as bool,
      vibration: fields[6] as bool,
      pushNotifications: fields[7] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, NotificationSettings obj) {
    writer
      ..writeByte(7)
      ..writeByte(1)
      ..write(obj.messages)
      ..writeByte(2)
      ..write(obj.groupMessages)
      ..writeByte(3)
      ..write(obj.calls)
      ..writeByte(4)
      ..write(obj.mentions)
      ..writeByte(5)
      ..write(obj.sound)
      ..writeByte(6)
      ..write(obj.vibration)
      ..writeByte(7)
      ..write(obj.pushNotifications);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotificationSettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationSettings _$NotificationSettingsFromJson(
        Map<String, dynamic> json) =>
    _NotificationSettings(
      messages: json['messages'] as bool? ?? true,
      groupMessages: json['groupMessages'] as bool? ?? true,
      calls: json['calls'] as bool? ?? true,
      mentions: json['mentions'] as bool? ?? true,
      sound: json['sound'] as bool? ?? true,
      vibration: json['vibration'] as bool? ?? true,
      pushNotifications: json['pushNotifications'] as bool? ?? true,
    );

Map<String, dynamic> _$NotificationSettingsToJson(
        _NotificationSettings instance) =>
    <String, dynamic>{
      'messages': instance.messages,
      'groupMessages': instance.groupMessages,
      'calls': instance.calls,
      'mentions': instance.mentions,
      'sound': instance.sound,
      'vibration': instance.vibration,
      'pushNotifications': instance.pushNotifications,
    };
