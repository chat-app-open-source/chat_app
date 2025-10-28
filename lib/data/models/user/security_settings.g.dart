// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'security_settings.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SecuritySettingsAdapter extends TypeAdapter<SecuritySettings> {
  @override
  final int typeId = 3;

  @override
  SecuritySettings read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SecuritySettings(
      loginAlerts: fields[1] as bool,
      passwordChangeAlerts: fields[2] as bool,
      newDeviceAlerts: fields[3] as bool,
      suspiciousActivityAlerts: fields[4] as bool,
      biometricLogin: fields[5] as bool,
      e2eEncryption: fields[6] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, SecuritySettings obj) {
    writer
      ..writeByte(6)
      ..writeByte(1)
      ..write(obj.loginAlerts)
      ..writeByte(2)
      ..write(obj.passwordChangeAlerts)
      ..writeByte(3)
      ..write(obj.newDeviceAlerts)
      ..writeByte(4)
      ..write(obj.suspiciousActivityAlerts)
      ..writeByte(5)
      ..write(obj.biometricLogin)
      ..writeByte(6)
      ..write(obj.e2eEncryption);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SecuritySettingsAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SecuritySettings _$SecuritySettingsFromJson(Map<String, dynamic> json) =>
    _SecuritySettings(
      loginAlerts: json['loginAlerts'] as bool? ?? true,
      passwordChangeAlerts: json['passwordChangeAlerts'] as bool? ?? true,
      newDeviceAlerts: json['newDeviceAlerts'] as bool? ?? true,
      suspiciousActivityAlerts:
          json['suspiciousActivityAlerts'] as bool? ?? true,
      biometricLogin: json['biometricLogin'] as bool? ?? false,
      e2eEncryption: json['e2eEncryption'] as bool? ?? true,
    );

Map<String, dynamic> _$SecuritySettingsToJson(_SecuritySettings instance) =>
    <String, dynamic>{
      'loginAlerts': instance.loginAlerts,
      'passwordChangeAlerts': instance.passwordChangeAlerts,
      'newDeviceAlerts': instance.newDeviceAlerts,
      'suspiciousActivityAlerts': instance.suspiciousActivityAlerts,
      'biometricLogin': instance.biometricLogin,
      'e2eEncryption': instance.e2eEncryption,
    };
