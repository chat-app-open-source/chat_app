import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'notification_settings.freezed.dart';
part 'notification_settings.g.dart';

@freezed
@HiveType(typeId: 2)
abstract class NotificationSettings with _$NotificationSettings {
  @HiveField(0)
  factory NotificationSettings({
    @HiveField(1) @Default(true) bool messages,
    @HiveField(2) @Default(true) bool groupMessages,
    @HiveField(3) @Default(true) bool calls,
    @HiveField(4) @Default(true) bool mentions,
    @HiveField(5) @Default(true) bool sound,
    @HiveField(6) @Default(true) bool vibration,
    @HiveField(7) @Default(true) bool pushNotifications,
  }) = _NotificationSettings;

  factory NotificationSettings.fromJson(Map<String, dynamic> json) =>
      _$NotificationSettingsFromJson(json);
}
