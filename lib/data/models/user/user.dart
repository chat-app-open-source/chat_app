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
  factory User({
    @HiveField(1) required String? id,
    @HiveField(2) required String email,
    @HiveField(3) String? password,
    @HiveField(4) required String username,
    @HiveField(5) required String firstName,
    @HiveField(6) required String lastName,
    @HiveField(7) String? phoneNumber,
    @HiveField(8) DateTime? dateOfBirth,
    @HiveField(9) String? profilePicture,
    @HiveField(10) String? coverPhoto,
    @HiveField(11) String? bio,
    @HiveField(12) @Default('offline') String status,
    @HiveField(13) required DateTime lastSeen,
    @HiveField(14) @Default(false) bool isVerified,
    @HiveField(15) String? verificationToken,
    @HiveField(16) String? resetPasswordToken,
    @HiveField(17) DateTime? resetPasswordExpires,
    @HiveField(18) @Default(null) String? oauthProvider,
    @HiveField(19) String? oauthId,
    @HiveField(20) @Default(null) String? gender,
    @HiveField(21) @Default('en') String language,
    @HiveField(22) String? country,
    @HiveField(23) required PrivacySettings privacySettings,
    @HiveField(24) required NotificationSettings notificationSettings,
    @HiveField(25) required SecuritySettings securitySettings,
    @HiveField(26)
    @UserDeviceTokenConverter()
    required List<DeviceToken> deviceTokens,
    @HiveField(27) @Default([]) List<String> subscribedTopics,
    @HiveField(28) @Default([]) List<String> contacts,
    @HiveField(29) @Default([]) List<String> blockedUsers,
    @HiveField(30) @Default([]) List<String> groups,
    @HiveField(31) @Default([]) List<String> callHistory,
    @HiveField(32) required DateTime createdAt,
    @HiveField(33) required DateTime updatedAt,
    @HiveField(34) @Default(false) bool isLocked,
    @HiveField(35) DateTime? lockUntil,
    @HiveField(36) @Default(null) String? lockReason,
    @HiveField(37) @Default(0) int lockCount,
    @HiveField(38) @Default(false) bool twoFactorEnabled,
    @HiveField(39) String? twoFactorSecret,
    @HiveField(40) @Default([]) List<String> twoFactorBackupCodes,
    @HiveField(41)
    @UserCredentialConverter()
    required List<Credential> credentials,
    @HiveField(42)
    @UserActiveSessionConverter()
    required List<ActiveSession> activeSessions,
    @HiveField(43) String? publicKey,
    @HiveField(44) String? privateKeyEncrypted,
    @HiveField(45) String? keySalt,
    @HiveField(46) required EncryptionSettings encryptionSettings,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
