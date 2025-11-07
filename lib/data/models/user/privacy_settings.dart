import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'privacy_settings.freezed.dart';
part 'privacy_settings.g.dart';

@freezed
@HiveType(typeId: 1)
abstract class PrivacySettings with _$PrivacySettings {
  @HiveField(0)
  const factory PrivacySettings({
    @HiveField(1) @Default('everyone') String lastSeen,
    @HiveField(2) @Default('everyone') String profilePhoto,
    @HiveField(3) @Default('everyone') String status,
    @HiveField(4) @Default(true) bool readReceipts,
    @HiveField(5) @Default(true) bool typingIndicators,
    @HiveField(6) @Default(true) bool onlineStatus,
  }) = _PrivacySettings;

  factory PrivacySettings.fromJson(Map<String, dynamic> json) =>
      _$PrivacySettingsFromJson(json);
}
