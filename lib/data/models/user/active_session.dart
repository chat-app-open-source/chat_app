import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'active_session.freezed.dart';
part 'active_session.g.dart';

@freezed
@HiveType(typeId: 6)
abstract class ActiveSession with _$ActiveSession {
  @HiveField(0)
  factory ActiveSession({
    @HiveField(1) required String sessionId,
    @HiveField(2) required String deviceType,
    @HiveField(3) required String userAgent,
    @HiveField(4) required String ipAddress,
    @HiveField(5) required DateTime lastActivity,
    @HiveField(6) required DateTime createdAt,
  }) = _ActiveSession;

  factory ActiveSession.fromJson(Map<String, dynamic> json) =>
      _$ActiveSessionFromJson(json);
}
