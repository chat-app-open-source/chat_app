import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

import '../../converters/converters.dart';
import 'active_session.dart';
import 'credential.dart';
import 'device_token.dart';
import 'encryption_settings.dart';
import 'notification_settings.dart';
import 'privacy_settings.dart';
import 'security_settings.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
@HiveType(typeId: 0)
abstract class User with _$User {
  @HiveField(0)
  const factory User({
    // === REQUIRED FIELDS ===
    @HiveField(1) @JsonKey(name: '_id') required String id,
    @HiveField(2) required String email,
    @HiveField(3) required String username,
    @HiveField(4) required String firstName,
    @HiveField(5) required String lastName,
    @HiveField(6) @Iso8601DateTimeConverter() required DateTime lastSeen,
    @HiveField(7) @Iso8601DateTimeConverter() required DateTime createdAt,
    @HiveField(8) @Iso8601DateTimeConverter() required DateTime updatedAt,
    @HiveField(9) required PrivacySettings privacySettings,
    @HiveField(10) required NotificationSettings notificationSettings,
    @HiveField(11) required SecuritySettings securitySettings,
    @HiveField(12) required EncryptionSettings encryptionSettings,

    // === OPTIONAL FIELDS ===
    @HiveField(13) String? phoneNumber,
    @HiveField(14) @NullableIso8601DateTimeConverter() DateTime? dateOfBirth,
    @HiveField(15) String? profilePicture,
    @HiveField(16) String? coverPhoto,
    @HiveField(17) String? bio,
    @HiveField(18) @Default('offline') String status,
    @HiveField(19) @Default(false) bool isVerified,
    @HiveField(20) String? oauthProvider,
    @HiveField(21) String? oauthId,
    @HiveField(22) String? gender,
    @HiveField(23) @Default('en') String language,
    @HiveField(24) String? country,

    // === LISTS ===
    @HiveField(25) @Default([]) List<String> subscribedTopics,
    @HiveField(26) @Default([]) List<String> contacts,
    @HiveField(27) @Default([]) List<String> blockedUsers,
    @HiveField(28) @Default([]) List<String> groups,
    @HiveField(29) @Default([]) List<String> callHistory,

    // === SECURITY FIELDS ===
    @HiveField(30) @Default(false) bool isLocked,
    @HiveField(31) @Default(0) int lockCount,
    @HiveField(32) @Default(false) bool twoFactorEnabled,

    // === NOT IN API - FOR LOCAL USE ONLY ===
    @HiveField(33) String? password,
    @HiveField(34) String? verificationToken,
    @HiveField(35) String? resetPasswordToken,
    @HiveField(36)
    @NullableIso8601DateTimeConverter()
    DateTime? resetPasswordExpires,
    @HiveField(37) @NullableIso8601DateTimeConverter() DateTime? lockUntil,
    @HiveField(38) String? lockReason,
    @HiveField(39) String? twoFactorSecret,
    @HiveField(40) @Default([]) List<String> twoFactorBackupCodes,

    // === COMPLEX LISTS ===
    @HiveField(41)
    @UserDeviceTokenConverter()
    @Default([])
    List<DeviceToken> deviceTokens,
    @HiveField(42)
    @UserCredentialConverter()
    @Default([])
    List<Credential> credentials,
    @HiveField(43)
    @UserActiveSessionConverter()
    @Default([])
    List<ActiveSession> activeSessions,

    // === ENCRYPTION KEYS ===
    @HiveField(44) String? publicKey,
    @HiveField(45) String? privateKeyEncrypted,
    @HiveField(46) String? keySalt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
