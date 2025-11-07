import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'security_settings.freezed.dart';
part 'security_settings.g.dart';

@freezed
@HiveType(typeId: 3)
abstract class SecuritySettings with _$SecuritySettings {
  @HiveField(0)
  const factory SecuritySettings({
    @HiveField(1) @Default(true) bool loginAlerts,
    @HiveField(2) @Default(true) bool passwordChangeAlerts,
    @HiveField(3) @Default(true) bool newDeviceAlerts,
    @HiveField(4) @Default(true) bool suspiciousActivityAlerts,
    @HiveField(5) @Default(false) bool biometricLogin,
    @HiveField(6) @Default(true) bool e2eEncryption,
  }) = _SecuritySettings;

  factory SecuritySettings.fromJson(Map<String, dynamic> json) =>
      _$SecuritySettingsFromJson(json);
}
