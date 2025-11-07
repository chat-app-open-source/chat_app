import 'package:chat_app/data/converters/converters.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'device_token.freezed.dart';
part 'device_token.g.dart';

@freezed
@HiveType(typeId: 7)
abstract class DeviceToken with _$DeviceToken {
  @HiveField(0)
  const factory DeviceToken({
    @HiveField(1) required String token,
    @HiveField(2) required String platform,
    @HiveField(3) @Iso8601DateTimeConverter() required DateTime createdAt,
  }) = _DeviceToken;

  factory DeviceToken.fromJson(Map<String, dynamic> json) =>
      _$DeviceTokenFromJson(json);
}
