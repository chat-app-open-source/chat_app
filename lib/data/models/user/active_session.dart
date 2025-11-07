import 'package:chat_app/data/converters/converters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'active_session.freezed.dart';
part 'active_session.g.dart';

@freezed
@HiveType(typeId: 6)
abstract class ActiveSession with _$ActiveSession {
  @HiveField(0)
  const factory ActiveSession({
    @HiveField(1) required String sessionId,
    @HiveField(2) required String deviceType,
    @HiveField(3) required String userAgent,
    @HiveField(4) required String ipAddress,
    @HiveField(5) @Iso8601DateTimeConverter() required DateTime lastActivity,
    @HiveField(6) @Iso8601DateTimeConverter() required DateTime createdAt,
  }) = _ActiveSession;

  factory ActiveSession.fromJson(Map<String, dynamic> json) =>
      _$ActiveSessionFromJson(json);
}
