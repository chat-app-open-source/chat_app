import 'package:chat_app/data/converters/converters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'encryption_settings.freezed.dart';
part 'encryption_settings.g.dart';

@freezed
@HiveType(typeId: 4)
abstract class EncryptionSettings with _$EncryptionSettings {
  @HiveField(0)
  factory EncryptionSettings({
    @HiveField(1) @Default('x25519-xsalsa20-poly1305') String algorithm,
    @HiveField(2) @Default(2592000000) int keyRotationInterval,
    @HiveField(3) @Iso8601DateTimeConverter() required DateTime lastKeyRotation,
  }) = _EncryptionSettings;

  factory EncryptionSettings.fromJson(Map<String, dynamic> json) =>
      _$EncryptionSettingsFromJson(json);
}
