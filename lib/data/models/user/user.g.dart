// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserAdapter extends TypeAdapter<User> {
  @override
  final int typeId = 0;

  @override
  User read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return User(
      id: fields[1] as String,
      email: fields[2] as String,
      username: fields[3] as String,
      firstName: fields[4] as String,
      lastName: fields[5] as String,
      lastSeen: fields[6] as DateTime,
      createdAt: fields[7] as DateTime,
      updatedAt: fields[8] as DateTime,
      privacySettings: fields[9] as PrivacySettings,
      notificationSettings: fields[10] as NotificationSettings,
      securitySettings: fields[11] as SecuritySettings,
      encryptionSettings: fields[12] as EncryptionSettings,
      phoneNumber: fields[13] as String?,
      dateOfBirth: fields[14] as DateTime?,
      profilePicture: fields[15] as String?,
      coverPhoto: fields[16] as String?,
      bio: fields[17] as String?,
      status: fields[18] as String,
      isVerified: fields[19] as bool,
      oauthProvider: fields[20] as String?,
      oauthId: fields[21] as String?,
      gender: fields[22] as String?,
      language: fields[23] as String,
      country: fields[24] as String?,
      subscribedTopics: (fields[25] as List).cast<String>(),
      contacts: (fields[26] as List).cast<String>(),
      blockedUsers: (fields[27] as List).cast<String>(),
      groups: (fields[28] as List).cast<String>(),
      callHistory: (fields[29] as List).cast<String>(),
      isLocked: fields[30] as bool,
      lockCount: fields[31] as int,
      twoFactorEnabled: fields[32] as bool,
      password: fields[33] as String?,
      verificationToken: fields[34] as String?,
      resetPasswordToken: fields[35] as String?,
      resetPasswordExpires: fields[36] as DateTime?,
      lockUntil: fields[37] as DateTime?,
      lockReason: fields[38] as String?,
      twoFactorSecret: fields[39] as String?,
      twoFactorBackupCodes: (fields[40] as List).cast<String>(),
      deviceTokens: (fields[41] as List).cast<DeviceToken>(),
      credentials: (fields[42] as List).cast<Credential>(),
      activeSessions: (fields[43] as List).cast<ActiveSession>(),
      publicKey: fields[44] as String?,
      privateKeyEncrypted: fields[45] as String?,
      keySalt: fields[46] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, User obj) {
    writer
      ..writeByte(46)
      ..writeByte(1)
      ..write(obj.id)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.username)
      ..writeByte(4)
      ..write(obj.firstName)
      ..writeByte(5)
      ..write(obj.lastName)
      ..writeByte(6)
      ..write(obj.lastSeen)
      ..writeByte(7)
      ..write(obj.createdAt)
      ..writeByte(8)
      ..write(obj.updatedAt)
      ..writeByte(9)
      ..write(obj.privacySettings)
      ..writeByte(10)
      ..write(obj.notificationSettings)
      ..writeByte(11)
      ..write(obj.securitySettings)
      ..writeByte(12)
      ..write(obj.encryptionSettings)
      ..writeByte(13)
      ..write(obj.phoneNumber)
      ..writeByte(14)
      ..write(obj.dateOfBirth)
      ..writeByte(15)
      ..write(obj.profilePicture)
      ..writeByte(16)
      ..write(obj.coverPhoto)
      ..writeByte(17)
      ..write(obj.bio)
      ..writeByte(18)
      ..write(obj.status)
      ..writeByte(19)
      ..write(obj.isVerified)
      ..writeByte(20)
      ..write(obj.oauthProvider)
      ..writeByte(21)
      ..write(obj.oauthId)
      ..writeByte(22)
      ..write(obj.gender)
      ..writeByte(23)
      ..write(obj.language)
      ..writeByte(24)
      ..write(obj.country)
      ..writeByte(25)
      ..write(obj.subscribedTopics)
      ..writeByte(26)
      ..write(obj.contacts)
      ..writeByte(27)
      ..write(obj.blockedUsers)
      ..writeByte(28)
      ..write(obj.groups)
      ..writeByte(29)
      ..write(obj.callHistory)
      ..writeByte(30)
      ..write(obj.isLocked)
      ..writeByte(31)
      ..write(obj.lockCount)
      ..writeByte(32)
      ..write(obj.twoFactorEnabled)
      ..writeByte(33)
      ..write(obj.password)
      ..writeByte(34)
      ..write(obj.verificationToken)
      ..writeByte(35)
      ..write(obj.resetPasswordToken)
      ..writeByte(36)
      ..write(obj.resetPasswordExpires)
      ..writeByte(37)
      ..write(obj.lockUntil)
      ..writeByte(38)
      ..write(obj.lockReason)
      ..writeByte(39)
      ..write(obj.twoFactorSecret)
      ..writeByte(40)
      ..write(obj.twoFactorBackupCodes)
      ..writeByte(41)
      ..write(obj.deviceTokens)
      ..writeByte(42)
      ..write(obj.credentials)
      ..writeByte(43)
      ..write(obj.activeSessions)
      ..writeByte(44)
      ..write(obj.publicKey)
      ..writeByte(45)
      ..write(obj.privateKeyEncrypted)
      ..writeByte(46)
      ..write(obj.keySalt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_User _$UserFromJson(Map<String, dynamic> json) => _User(
      id: json['_id'] as String,
      email: json['email'] as String,
      username: json['username'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      lastSeen:
          const Iso8601DateTimeConverter().fromJson(json['lastSeen'] as String),
      createdAt: const Iso8601DateTimeConverter()
          .fromJson(json['createdAt'] as String),
      updatedAt: const Iso8601DateTimeConverter()
          .fromJson(json['updatedAt'] as String),
      privacySettings: PrivacySettings.fromJson(
          json['privacySettings'] as Map<String, dynamic>),
      notificationSettings: NotificationSettings.fromJson(
          json['notificationSettings'] as Map<String, dynamic>),
      securitySettings: SecuritySettings.fromJson(
          json['securitySettings'] as Map<String, dynamic>),
      encryptionSettings: EncryptionSettings.fromJson(
          json['encryptionSettings'] as Map<String, dynamic>),
      phoneNumber: json['phoneNumber'] as String?,
      dateOfBirth: const NullableIso8601DateTimeConverter()
          .fromJson(json['dateOfBirth'] as String?),
      profilePicture: json['profilePicture'] as String?,
      coverPhoto: json['coverPhoto'] as String?,
      bio: json['bio'] as String?,
      status: json['status'] as String? ?? 'offline',
      isVerified: json['isVerified'] as bool? ?? false,
      oauthProvider: json['oauthProvider'] as String?,
      oauthId: json['oauthId'] as String?,
      gender: json['gender'] as String?,
      language: json['language'] as String? ?? 'en',
      country: json['country'] as String?,
      subscribedTopics: (json['subscribedTopics'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      contacts: (json['contacts'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      blockedUsers: (json['blockedUsers'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      groups: (json['groups'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      callHistory: (json['callHistory'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      isLocked: json['isLocked'] as bool? ?? false,
      lockCount: (json['lockCount'] as num?)?.toInt() ?? 0,
      twoFactorEnabled: json['twoFactorEnabled'] as bool? ?? false,
      password: json['password'] as String?,
      verificationToken: json['verificationToken'] as String?,
      resetPasswordToken: json['resetPasswordToken'] as String?,
      resetPasswordExpires: const NullableIso8601DateTimeConverter()
          .fromJson(json['resetPasswordExpires'] as String?),
      lockUntil: const NullableIso8601DateTimeConverter()
          .fromJson(json['lockUntil'] as String?),
      lockReason: json['lockReason'] as String?,
      twoFactorSecret: json['twoFactorSecret'] as String?,
      twoFactorBackupCodes: (json['twoFactorBackupCodes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      deviceTokens: json['deviceTokens'] == null
          ? const []
          : const UserDeviceTokenConverter().fromJson(json['deviceTokens']),
      credentials: json['credentials'] == null
          ? const []
          : const UserCredentialConverter().fromJson(json['credentials']),
      activeSessions: (json['activeSessions'] as List<dynamic>?)
              ?.map((e) => ActiveSession.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      publicKey: json['publicKey'] as String?,
      privateKeyEncrypted: json['privateKeyEncrypted'] as String?,
      keySalt: json['keySalt'] as String?,
    );

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
      '_id': instance.id,
      'email': instance.email,
      'username': instance.username,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'lastSeen': const Iso8601DateTimeConverter().toJson(instance.lastSeen),
      'createdAt': const Iso8601DateTimeConverter().toJson(instance.createdAt),
      'updatedAt': const Iso8601DateTimeConverter().toJson(instance.updatedAt),
      'privacySettings': instance.privacySettings,
      'notificationSettings': instance.notificationSettings,
      'securitySettings': instance.securitySettings,
      'encryptionSettings': instance.encryptionSettings,
      'phoneNumber': instance.phoneNumber,
      'dateOfBirth':
          const NullableIso8601DateTimeConverter().toJson(instance.dateOfBirth),
      'profilePicture': instance.profilePicture,
      'coverPhoto': instance.coverPhoto,
      'bio': instance.bio,
      'status': instance.status,
      'isVerified': instance.isVerified,
      'oauthProvider': instance.oauthProvider,
      'oauthId': instance.oauthId,
      'gender': instance.gender,
      'language': instance.language,
      'country': instance.country,
      'subscribedTopics': instance.subscribedTopics,
      'contacts': instance.contacts,
      'blockedUsers': instance.blockedUsers,
      'groups': instance.groups,
      'callHistory': instance.callHistory,
      'isLocked': instance.isLocked,
      'lockCount': instance.lockCount,
      'twoFactorEnabled': instance.twoFactorEnabled,
      'password': instance.password,
      'verificationToken': instance.verificationToken,
      'resetPasswordToken': instance.resetPasswordToken,
      'resetPasswordExpires': const NullableIso8601DateTimeConverter()
          .toJson(instance.resetPasswordExpires),
      'lockUntil':
          const NullableIso8601DateTimeConverter().toJson(instance.lockUntil),
      'lockReason': instance.lockReason,
      'twoFactorSecret': instance.twoFactorSecret,
      'twoFactorBackupCodes': instance.twoFactorBackupCodes,
      'deviceTokens':
          const UserDeviceTokenConverter().toJson(instance.deviceTokens),
      'credentials':
          const UserCredentialConverter().toJson(instance.credentials),
      'activeSessions': instance.activeSessions,
      'publicKey': instance.publicKey,
      'privateKeyEncrypted': instance.privateKeyEncrypted,
      'keySalt': instance.keySalt,
    };
