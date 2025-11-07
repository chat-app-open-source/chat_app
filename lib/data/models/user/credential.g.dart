// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credential.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class CredentialAdapter extends TypeAdapter<Credential> {
  @override
  final int typeId = 5;

  @override
  Credential read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Credential(
      id: fields[1] as String,
      publicKey: fields[2] as Uint8List,
      counter: fields[3] as int,
      transports: (fields[4] as List).cast<String>(),
      deviceType: fields[5] as String,
      deviceName: fields[6] as String,
      webauthnUserID: fields[7] as String,
      deviceTypeInternal: fields[8] as String,
      backedUp: fields[9] as bool,
      createdAt: fields[10] as DateTime,
      lastUsed: fields[11] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, Credential obj) {
    writer
      ..writeByte(11)
      ..writeByte(1)
      ..write(obj.id)
      ..writeByte(2)
      ..write(obj.publicKey)
      ..writeByte(3)
      ..write(obj.counter)
      ..writeByte(4)
      ..write(obj.transports)
      ..writeByte(5)
      ..write(obj.deviceType)
      ..writeByte(6)
      ..write(obj.deviceName)
      ..writeByte(7)
      ..write(obj.webauthnUserID)
      ..writeByte(8)
      ..write(obj.deviceTypeInternal)
      ..writeByte(9)
      ..write(obj.backedUp)
      ..writeByte(10)
      ..write(obj.createdAt)
      ..writeByte(11)
      ..write(obj.lastUsed);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CredentialAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Credential _$CredentialFromJson(Map<String, dynamic> json) => _Credential(
      id: json['id'] as String,
      publicKey: const Uint8ListConverter().fromJson(json['publicKey']),
      counter: (json['counter'] as num?)?.toInt() ?? 0,
      transports: (json['transports'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      deviceType: json['deviceType'] as String? ?? 'android',
      deviceName: json['deviceName'] as String? ?? 'Unknown Device',
      webauthnUserID: json['webauthnUserID'] as String,
      deviceTypeInternal:
          json['deviceTypeInternal'] as String? ?? 'singleDevice',
      backedUp: json['backedUp'] as bool? ?? false,
      createdAt: const Iso8601DateTimeConverter()
          .fromJson(json['createdAt'] as String),
      lastUsed: const NullableIso8601DateTimeConverter()
          .fromJson(json['lastUsed'] as String?),
    );

Map<String, dynamic> _$CredentialToJson(_Credential instance) =>
    <String, dynamic>{
      'id': instance.id,
      'publicKey': const Uint8ListConverter().toJson(instance.publicKey),
      'counter': instance.counter,
      'transports': instance.transports,
      'deviceType': instance.deviceType,
      'deviceName': instance.deviceName,
      'webauthnUserID': instance.webauthnUserID,
      'deviceTypeInternal': instance.deviceTypeInternal,
      'backedUp': instance.backedUp,
      'createdAt': const Iso8601DateTimeConverter().toJson(instance.createdAt),
      'lastUsed':
          const NullableIso8601DateTimeConverter().toJson(instance.lastUsed),
    };
