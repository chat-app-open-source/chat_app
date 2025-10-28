import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

import '../../converters/converters.dart';

part 'credential.freezed.dart';
part 'credential.g.dart';

@freezed
@HiveType(typeId: 5)
abstract class Credential with _$Credential {
  @HiveField(0)
  factory Credential({
    @HiveField(1) required String id,
    @HiveField(2) @Uint8ListConverter() required Uint8List publicKey,
    @HiveField(3) @Default(0) int counter,
    @HiveField(4) @Default([]) List<String> transports,
    @HiveField(5) @Default('web') String deviceType,
    @HiveField(6) @Default('Unknown Device') String deviceName,
    @HiveField(7) required String webauthnUserID,
    @HiveField(8) @Default('singleDevice') String deviceTypeInternal,
    @HiveField(9) @Default(false) bool backedUp,
    @HiveField(10) required DateTime createdAt,
    @HiveField(11) DateTime? lastUsed,
  }) = _Credential;

  factory Credential.fromJson(Map<String, dynamic> json) =>
      _$CredentialFromJson(json);
}
