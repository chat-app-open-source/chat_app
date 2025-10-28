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
      id: fields[1] as String?,
      email: fields[2] as String,
      password: fields[3] as String?,
      username: fields[4] as String,
      firstName: fields[5] as String,
      lastName: fields[6] as String,
      phoneNumber: fields[7] as String?,
      dateOfBirth: fields[8] as DateTime?,
      profilePicture: fields[9] as String?,
      coverPhoto: fields[10] as String?,
      bio: fields[11] as String?,
      status: fields[12] as String,
      lastSeen: fields[13] as DateTime,
      isVerified: fields[14] as bool,
      verificationToken: fields[15] as String?,
      resetPasswordToken: fields[16] as String?,
      resetPasswordExpires: fields[17] as DateTime?,
      oauthProvider: fields[18] as String?,
      oauthId: fields[19] as String?,
      gender: fields[20] as String?,
      language: fields[21] as String,
      country: fields[22] as String?,
      privacySettings: fields[23] as PrivacySettings,
      notificationSettings: fields[24] as NotificationSettings,
      securitySettings: fields[25] as SecuritySettings,
      deviceTokens: (fields[26] as List).cast<DeviceToken>(),
      subscribedTopics: (fields[27] as List).cast<String>(),
      contacts: (fields[28] as List).cast<String>(),
      blockedUsers: (fields[29] as List).cast<String>(),
      groups: (fields[30] as List).cast<String>(),
      callHistory: (fields[31] as List).cast<String>(),
      createdAt: fields[32] as DateTime,
      updatedAt: fields[33] as DateTime,
      isLocked: fields[34] as bool,
      lockUntil: fields[35] as DateTime?,
      lockReason: fields[36] as String?,
      lockCount: fields[37] as int,
      twoFactorEnabled: fields[38] as bool,
      twoFactorSecret: fields[39] as String?,
      twoFactorBackupCodes: (fields[40] as List).cast<String>(),
      credentials: (fields[41] as List).cast<Credential>(),
      activeSessions: (fields[42] as List).cast<ActiveSession>(),
      publicKey: fields[43] as String?,
      privateKeyEncrypted: fields[44] as String?,
      keySalt: fields[45] as String?,
      encryptionSettings: fields[46] as EncryptionSettings,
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
      ..write(obj.password)
      ..writeByte(4)
      ..write(obj.username)
      ..writeByte(5)
      ..write(obj.firstName)
      ..writeByte(6)
      ..write(obj.lastName)
      ..writeByte(7)
      ..write(obj.phoneNumber)
      ..writeByte(8)
      ..write(obj.dateOfBirth)
      ..writeByte(9)
      ..write(obj.profilePicture)
      ..writeByte(10)
      ..write(obj.coverPhoto)
      ..writeByte(11)
      ..write(obj.bio)
      ..writeByte(12)
      ..write(obj.status)
      ..writeByte(13)
      ..write(obj.lastSeen)
      ..writeByte(14)
      ..write(obj.isVerified)
      ..writeByte(15)
      ..write(obj.verificationToken)
      ..writeByte(16)
      ..write(obj.resetPasswordToken)
      ..writeByte(17)
      ..write(obj.resetPasswordExpires)
      ..writeByte(18)
      ..write(obj.oauthProvider)
      ..writeByte(19)
      ..write(obj.oauthId)
      ..writeByte(20)
      ..write(obj.gender)
      ..writeByte(21)
      ..write(obj.language)
      ..writeByte(22)
      ..write(obj.country)
      ..writeByte(23)
      ..write(obj.privacySettings)
      ..writeByte(24)
      ..write(obj.notificationSettings)
      ..writeByte(25)
      ..write(obj.securitySettings)
      ..writeByte(26)
      ..write(obj.deviceTokens)
      ..writeByte(27)
      ..write(obj.subscribedTopics)
      ..writeByte(28)
      ..write(obj.contacts)
      ..writeByte(29)
      ..write(obj.blockedUsers)
      ..writeByte(30)
      ..write(obj.groups)
      ..writeByte(31)
      ..write(obj.callHistory)
      ..writeByte(32)
      ..write(obj.createdAt)
      ..writeByte(33)
      ..write(obj.updatedAt)
      ..writeByte(34)
      ..write(obj.isLocked)
      ..writeByte(35)
      ..write(obj.lockUntil)
      ..writeByte(36)
      ..write(obj.lockReason)
      ..writeByte(37)
      ..write(obj.lockCount)
      ..writeByte(38)
      ..write(obj.twoFactorEnabled)
      ..writeByte(39)
      ..write(obj.twoFactorSecret)
      ..writeByte(40)
      ..write(obj.twoFactorBackupCodes)
      ..writeByte(41)
      ..write(obj.credentials)
      ..writeByte(42)
      ..write(obj.activeSessions)
      ..writeByte(43)
      ..write(obj.publicKey)
      ..writeByte(44)
      ..write(obj.privateKeyEncrypted)
      ..writeByte(45)
      ..write(obj.keySalt)
      ..writeByte(46)
      ..write(obj.encryptionSettings);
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
      id: json['id'] as String?,
      email: json['email'] as String,
      password: json['password'] as String?,
      username: json['username'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      dateOfBirth: json['dateOfBirth'] == null
          ? null
          : DateTime.parse(json['dateOfBirth'] as String),
      profilePicture: json['profilePicture'] as String?,
      coverPhoto: json['coverPhoto'] as String?,
      bio: json['bio'] as String?,
      status: json['status'] as String? ?? 'offline',
      lastSeen: DateTime.parse(json['lastSeen'] as String),
      isVerified: json['isVerified'] as bool? ?? false,
      verificationToken: json['verificationToken'] as String?,
      resetPasswordToken: json['resetPasswordToken'] as String?,
      resetPasswordExpires: json['resetPasswordExpires'] == null
          ? null
          : DateTime.parse(json['resetPasswordExpires'] as String),
      oauthProvider: json['oauthProvider'] as String?,
      oauthId: json['oauthId'] as String?,
      gender: json['gender'] as String?,
      language: json['language'] as String? ?? 'en',
      country: json['country'] as String?,
      privacySettings: PrivacySettings.fromJson(
          json['privacySettings'] as Map<String, dynamic>),
      notificationSettings: NotificationSettings.fromJson(
          json['notificationSettings'] as Map<String, dynamic>),
      securitySettings: SecuritySettings.fromJson(
          json['securitySettings'] as Map<String, dynamic>),
      deviceTokens: const UserDeviceTokenConverter()
          .fromJson(json['deviceTokens'] as List),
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
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isLocked: json['isLocked'] as bool? ?? false,
      lockUntil: json['lockUntil'] == null
          ? null
          : DateTime.parse(json['lockUntil'] as String),
      lockReason: json['lockReason'] as String?,
      lockCount: (json['lockCount'] as num?)?.toInt() ?? 0,
      twoFactorEnabled: json['twoFactorEnabled'] as bool? ?? false,
      twoFactorSecret: json['twoFactorSecret'] as String?,
      twoFactorBackupCodes: (json['twoFactorBackupCodes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      credentials:
          const UserCredentialConverter().fromJson(json['credentials'] as List),
      activeSessions: const UserActiveSessionConverter()
          .fromJson(json['activeSessions'] as List),
      publicKey: json['publicKey'] as String?,
      privateKeyEncrypted: json['privateKeyEncrypted'] as String?,
      keySalt: json['keySalt'] as String?,
      encryptionSettings: EncryptionSettings.fromJson(
          json['encryptionSettings'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserToJson(_User instance) => <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'password': instance.password,
      'username': instance.username,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'phoneNumber': instance.phoneNumber,
      'dateOfBirth': instance.dateOfBirth?.toIso8601String(),
      'profilePicture': instance.profilePicture,
      'coverPhoto': instance.coverPhoto,
      'bio': instance.bio,
      'status': instance.status,
      'lastSeen': instance.lastSeen.toIso8601String(),
      'isVerified': instance.isVerified,
      'verificationToken': instance.verificationToken,
      'resetPasswordToken': instance.resetPasswordToken,
      'resetPasswordExpires': instance.resetPasswordExpires?.toIso8601String(),
      'oauthProvider': instance.oauthProvider,
      'oauthId': instance.oauthId,
      'gender': instance.gender,
      'language': instance.language,
      'country': instance.country,
      'privacySettings': instance.privacySettings,
      'notificationSettings': instance.notificationSettings,
      'securitySettings': instance.securitySettings,
      'deviceTokens':
          const UserDeviceTokenConverter().toJson(instance.deviceTokens),
      'subscribedTopics': instance.subscribedTopics,
      'contacts': instance.contacts,
      'blockedUsers': instance.blockedUsers,
      'groups': instance.groups,
      'callHistory': instance.callHistory,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isLocked': instance.isLocked,
      'lockUntil': instance.lockUntil?.toIso8601String(),
      'lockReason': instance.lockReason,
      'lockCount': instance.lockCount,
      'twoFactorEnabled': instance.twoFactorEnabled,
      'twoFactorSecret': instance.twoFactorSecret,
      'twoFactorBackupCodes': instance.twoFactorBackupCodes,
      'credentials':
          const UserCredentialConverter().toJson(instance.credentials),
      'activeSessions':
          const UserActiveSessionConverter().toJson(instance.activeSessions),
      'publicKey': instance.publicKey,
      'privateKeyEncrypted': instance.privateKeyEncrypted,
      'keySalt': instance.keySalt,
      'encryptionSettings': instance.encryptionSettings,
    };
