// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$User {
  @HiveField(1)
  String? get id;
  @HiveField(2)
  String get email;
  @HiveField(3)
  String? get password;
  @HiveField(4)
  String get username;
  @HiveField(5)
  String get firstName;
  @HiveField(6)
  String get lastName;
  @HiveField(7)
  String? get phoneNumber;
  @HiveField(8)
  DateTime? get dateOfBirth;
  @HiveField(9)
  String? get profilePicture;
  @HiveField(10)
  String? get coverPhoto;
  @HiveField(11)
  String? get bio;
  @HiveField(12)
  String get status;
  @HiveField(13)
  DateTime get lastSeen;
  @HiveField(14)
  bool get isVerified;
  @HiveField(15)
  String? get verificationToken;
  @HiveField(16)
  String? get resetPasswordToken;
  @HiveField(17)
  DateTime? get resetPasswordExpires;
  @HiveField(18)
  String? get oauthProvider;
  @HiveField(19)
  String? get oauthId;
  @HiveField(20)
  String? get gender;
  @HiveField(21)
  String get language;
  @HiveField(22)
  String? get country;
  @HiveField(23)
  PrivacySettings get privacySettings;
  @HiveField(24)
  NotificationSettings get notificationSettings;
  @HiveField(25)
  SecuritySettings get securitySettings;
  @HiveField(26)
  @UserDeviceTokenConverter()
  List<DeviceToken> get deviceTokens;
  @HiveField(27)
  List<String> get subscribedTopics;
  @HiveField(28)
  List<String> get contacts;
  @HiveField(29)
  List<String> get blockedUsers;
  @HiveField(30)
  List<String> get groups;
  @HiveField(31)
  List<String> get callHistory;
  @HiveField(32)
  DateTime get createdAt;
  @HiveField(33)
  DateTime get updatedAt;
  @HiveField(34)
  bool get isLocked;
  @HiveField(35)
  DateTime? get lockUntil;
  @HiveField(36)
  String? get lockReason;
  @HiveField(37)
  int get lockCount;
  @HiveField(38)
  bool get twoFactorEnabled;
  @HiveField(39)
  String? get twoFactorSecret;
  @HiveField(40)
  List<String> get twoFactorBackupCodes;
  @HiveField(41)
  @UserCredentialConverter()
  List<Credential> get credentials;
  @HiveField(42)
  @UserActiveSessionConverter()
  List<ActiveSession> get activeSessions;
  @HiveField(43)
  String? get publicKey;
  @HiveField(44)
  String? get privateKeyEncrypted;
  @HiveField(45)
  String? get keySalt;
  @HiveField(46)
  EncryptionSettings get encryptionSettings;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UserCopyWith<User> get copyWith =>
      _$UserCopyWithImpl<User>(this as User, _$identity);

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is User &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.profilePicture, profilePicture) ||
                other.profilePicture == profilePicture) &&
            (identical(other.coverPhoto, coverPhoto) ||
                other.coverPhoto == coverPhoto) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.lastSeen, lastSeen) ||
                other.lastSeen == lastSeen) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.verificationToken, verificationToken) ||
                other.verificationToken == verificationToken) &&
            (identical(other.resetPasswordToken, resetPasswordToken) ||
                other.resetPasswordToken == resetPasswordToken) &&
            (identical(other.resetPasswordExpires, resetPasswordExpires) ||
                other.resetPasswordExpires == resetPasswordExpires) &&
            (identical(other.oauthProvider, oauthProvider) ||
                other.oauthProvider == oauthProvider) &&
            (identical(other.oauthId, oauthId) || other.oauthId == oauthId) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.privacySettings, privacySettings) ||
                other.privacySettings == privacySettings) &&
            (identical(other.notificationSettings, notificationSettings) ||
                other.notificationSettings == notificationSettings) &&
            (identical(other.securitySettings, securitySettings) ||
                other.securitySettings == securitySettings) &&
            const DeepCollectionEquality()
                .equals(other.deviceTokens, deviceTokens) &&
            const DeepCollectionEquality()
                .equals(other.subscribedTopics, subscribedTopics) &&
            const DeepCollectionEquality().equals(other.contacts, contacts) &&
            const DeepCollectionEquality()
                .equals(other.blockedUsers, blockedUsers) &&
            const DeepCollectionEquality().equals(other.groups, groups) &&
            const DeepCollectionEquality()
                .equals(other.callHistory, callHistory) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.isLocked, isLocked) ||
                other.isLocked == isLocked) &&
            (identical(other.lockUntil, lockUntil) ||
                other.lockUntil == lockUntil) &&
            (identical(other.lockReason, lockReason) ||
                other.lockReason == lockReason) &&
            (identical(other.lockCount, lockCount) ||
                other.lockCount == lockCount) &&
            (identical(other.twoFactorEnabled, twoFactorEnabled) ||
                other.twoFactorEnabled == twoFactorEnabled) &&
            (identical(other.twoFactorSecret, twoFactorSecret) ||
                other.twoFactorSecret == twoFactorSecret) &&
            const DeepCollectionEquality()
                .equals(other.twoFactorBackupCodes, twoFactorBackupCodes) &&
            const DeepCollectionEquality()
                .equals(other.credentials, credentials) &&
            const DeepCollectionEquality()
                .equals(other.activeSessions, activeSessions) &&
            (identical(other.publicKey, publicKey) ||
                other.publicKey == publicKey) &&
            (identical(other.privateKeyEncrypted, privateKeyEncrypted) ||
                other.privateKeyEncrypted == privateKeyEncrypted) &&
            (identical(other.keySalt, keySalt) || other.keySalt == keySalt) &&
            (identical(other.encryptionSettings, encryptionSettings) ||
                other.encryptionSettings == encryptionSettings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        email,
        password,
        username,
        firstName,
        lastName,
        phoneNumber,
        dateOfBirth,
        profilePicture,
        coverPhoto,
        bio,
        status,
        lastSeen,
        isVerified,
        verificationToken,
        resetPasswordToken,
        resetPasswordExpires,
        oauthProvider,
        oauthId,
        gender,
        language,
        country,
        privacySettings,
        notificationSettings,
        securitySettings,
        const DeepCollectionEquality().hash(deviceTokens),
        const DeepCollectionEquality().hash(subscribedTopics),
        const DeepCollectionEquality().hash(contacts),
        const DeepCollectionEquality().hash(blockedUsers),
        const DeepCollectionEquality().hash(groups),
        const DeepCollectionEquality().hash(callHistory),
        createdAt,
        updatedAt,
        isLocked,
        lockUntil,
        lockReason,
        lockCount,
        twoFactorEnabled,
        twoFactorSecret,
        const DeepCollectionEquality().hash(twoFactorBackupCodes),
        const DeepCollectionEquality().hash(credentials),
        const DeepCollectionEquality().hash(activeSessions),
        publicKey,
        privateKeyEncrypted,
        keySalt,
        encryptionSettings
      ]);

  @override
  String toString() {
    return 'User(id: $id, email: $email, password: $password, username: $username, firstName: $firstName, lastName: $lastName, phoneNumber: $phoneNumber, dateOfBirth: $dateOfBirth, profilePicture: $profilePicture, coverPhoto: $coverPhoto, bio: $bio, status: $status, lastSeen: $lastSeen, isVerified: $isVerified, verificationToken: $verificationToken, resetPasswordToken: $resetPasswordToken, resetPasswordExpires: $resetPasswordExpires, oauthProvider: $oauthProvider, oauthId: $oauthId, gender: $gender, language: $language, country: $country, privacySettings: $privacySettings, notificationSettings: $notificationSettings, securitySettings: $securitySettings, deviceTokens: $deviceTokens, subscribedTopics: $subscribedTopics, contacts: $contacts, blockedUsers: $blockedUsers, groups: $groups, callHistory: $callHistory, createdAt: $createdAt, updatedAt: $updatedAt, isLocked: $isLocked, lockUntil: $lockUntil, lockReason: $lockReason, lockCount: $lockCount, twoFactorEnabled: $twoFactorEnabled, twoFactorSecret: $twoFactorSecret, twoFactorBackupCodes: $twoFactorBackupCodes, credentials: $credentials, activeSessions: $activeSessions, publicKey: $publicKey, privateKeyEncrypted: $privateKeyEncrypted, keySalt: $keySalt, encryptionSettings: $encryptionSettings)';
  }
}

/// @nodoc
abstract mixin class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) _then) =
      _$UserCopyWithImpl;
  @useResult
  $Res call(
      {@HiveField(1) String? id,
      @HiveField(2) String email,
      @HiveField(3) String? password,
      @HiveField(4) String username,
      @HiveField(5) String firstName,
      @HiveField(6) String lastName,
      @HiveField(7) String? phoneNumber,
      @HiveField(8) DateTime? dateOfBirth,
      @HiveField(9) String? profilePicture,
      @HiveField(10) String? coverPhoto,
      @HiveField(11) String? bio,
      @HiveField(12) String status,
      @HiveField(13) DateTime lastSeen,
      @HiveField(14) bool isVerified,
      @HiveField(15) String? verificationToken,
      @HiveField(16) String? resetPasswordToken,
      @HiveField(17) DateTime? resetPasswordExpires,
      @HiveField(18) String? oauthProvider,
      @HiveField(19) String? oauthId,
      @HiveField(20) String? gender,
      @HiveField(21) String language,
      @HiveField(22) String? country,
      @HiveField(23) PrivacySettings privacySettings,
      @HiveField(24) NotificationSettings notificationSettings,
      @HiveField(25) SecuritySettings securitySettings,
      @HiveField(26) @UserDeviceTokenConverter() List<DeviceToken> deviceTokens,
      @HiveField(27) List<String> subscribedTopics,
      @HiveField(28) List<String> contacts,
      @HiveField(29) List<String> blockedUsers,
      @HiveField(30) List<String> groups,
      @HiveField(31) List<String> callHistory,
      @HiveField(32) DateTime createdAt,
      @HiveField(33) DateTime updatedAt,
      @HiveField(34) bool isLocked,
      @HiveField(35) DateTime? lockUntil,
      @HiveField(36) String? lockReason,
      @HiveField(37) int lockCount,
      @HiveField(38) bool twoFactorEnabled,
      @HiveField(39) String? twoFactorSecret,
      @HiveField(40) List<String> twoFactorBackupCodes,
      @HiveField(41) @UserCredentialConverter() List<Credential> credentials,
      @HiveField(42)
      @UserActiveSessionConverter()
      List<ActiveSession> activeSessions,
      @HiveField(43) String? publicKey,
      @HiveField(44) String? privateKeyEncrypted,
      @HiveField(45) String? keySalt,
      @HiveField(46) EncryptionSettings encryptionSettings});

  $PrivacySettingsCopyWith<$Res> get privacySettings;
  $NotificationSettingsCopyWith<$Res> get notificationSettings;
  $SecuritySettingsCopyWith<$Res> get securitySettings;
  $EncryptionSettingsCopyWith<$Res> get encryptionSettings;
}

/// @nodoc
class _$UserCopyWithImpl<$Res> implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._self, this._then);

  final User _self;
  final $Res Function(User) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? email = null,
    Object? password = freezed,
    Object? username = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? phoneNumber = freezed,
    Object? dateOfBirth = freezed,
    Object? profilePicture = freezed,
    Object? coverPhoto = freezed,
    Object? bio = freezed,
    Object? status = null,
    Object? lastSeen = null,
    Object? isVerified = null,
    Object? verificationToken = freezed,
    Object? resetPasswordToken = freezed,
    Object? resetPasswordExpires = freezed,
    Object? oauthProvider = freezed,
    Object? oauthId = freezed,
    Object? gender = freezed,
    Object? language = null,
    Object? country = freezed,
    Object? privacySettings = null,
    Object? notificationSettings = null,
    Object? securitySettings = null,
    Object? deviceTokens = null,
    Object? subscribedTopics = null,
    Object? contacts = null,
    Object? blockedUsers = null,
    Object? groups = null,
    Object? callHistory = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? isLocked = null,
    Object? lockUntil = freezed,
    Object? lockReason = freezed,
    Object? lockCount = null,
    Object? twoFactorEnabled = null,
    Object? twoFactorSecret = freezed,
    Object? twoFactorBackupCodes = null,
    Object? credentials = null,
    Object? activeSessions = null,
    Object? publicKey = freezed,
    Object? privateKeyEncrypted = freezed,
    Object? keySalt = freezed,
    Object? encryptionSettings = null,
  }) {
    return _then(_self.copyWith(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: freezed == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String?,
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _self.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _self.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: freezed == phoneNumber
          ? _self.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      dateOfBirth: freezed == dateOfBirth
          ? _self.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      profilePicture: freezed == profilePicture
          ? _self.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
              as String?,
      coverPhoto: freezed == coverPhoto
          ? _self.coverPhoto
          : coverPhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _self.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      lastSeen: null == lastSeen
          ? _self.lastSeen
          : lastSeen // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isVerified: null == isVerified
          ? _self.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      verificationToken: freezed == verificationToken
          ? _self.verificationToken
          : verificationToken // ignore: cast_nullable_to_non_nullable
              as String?,
      resetPasswordToken: freezed == resetPasswordToken
          ? _self.resetPasswordToken
          : resetPasswordToken // ignore: cast_nullable_to_non_nullable
              as String?,
      resetPasswordExpires: freezed == resetPasswordExpires
          ? _self.resetPasswordExpires
          : resetPasswordExpires // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      oauthProvider: freezed == oauthProvider
          ? _self.oauthProvider
          : oauthProvider // ignore: cast_nullable_to_non_nullable
              as String?,
      oauthId: freezed == oauthId
          ? _self.oauthId
          : oauthId // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      language: null == language
          ? _self.language
          : language // ignore: cast_nullable_to_non_nullable
              as String,
      country: freezed == country
          ? _self.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      privacySettings: null == privacySettings
          ? _self.privacySettings
          : privacySettings // ignore: cast_nullable_to_non_nullable
              as PrivacySettings,
      notificationSettings: null == notificationSettings
          ? _self.notificationSettings
          : notificationSettings // ignore: cast_nullable_to_non_nullable
              as NotificationSettings,
      securitySettings: null == securitySettings
          ? _self.securitySettings
          : securitySettings // ignore: cast_nullable_to_non_nullable
              as SecuritySettings,
      deviceTokens: null == deviceTokens
          ? _self.deviceTokens
          : deviceTokens // ignore: cast_nullable_to_non_nullable
              as List<DeviceToken>,
      subscribedTopics: null == subscribedTopics
          ? _self.subscribedTopics
          : subscribedTopics // ignore: cast_nullable_to_non_nullable
              as List<String>,
      contacts: null == contacts
          ? _self.contacts
          : contacts // ignore: cast_nullable_to_non_nullable
              as List<String>,
      blockedUsers: null == blockedUsers
          ? _self.blockedUsers
          : blockedUsers // ignore: cast_nullable_to_non_nullable
              as List<String>,
      groups: null == groups
          ? _self.groups
          : groups // ignore: cast_nullable_to_non_nullable
              as List<String>,
      callHistory: null == callHistory
          ? _self.callHistory
          : callHistory // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isLocked: null == isLocked
          ? _self.isLocked
          : isLocked // ignore: cast_nullable_to_non_nullable
              as bool,
      lockUntil: freezed == lockUntil
          ? _self.lockUntil
          : lockUntil // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lockReason: freezed == lockReason
          ? _self.lockReason
          : lockReason // ignore: cast_nullable_to_non_nullable
              as String?,
      lockCount: null == lockCount
          ? _self.lockCount
          : lockCount // ignore: cast_nullable_to_non_nullable
              as int,
      twoFactorEnabled: null == twoFactorEnabled
          ? _self.twoFactorEnabled
          : twoFactorEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      twoFactorSecret: freezed == twoFactorSecret
          ? _self.twoFactorSecret
          : twoFactorSecret // ignore: cast_nullable_to_non_nullable
              as String?,
      twoFactorBackupCodes: null == twoFactorBackupCodes
          ? _self.twoFactorBackupCodes
          : twoFactorBackupCodes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      credentials: null == credentials
          ? _self.credentials
          : credentials // ignore: cast_nullable_to_non_nullable
              as List<Credential>,
      activeSessions: null == activeSessions
          ? _self.activeSessions
          : activeSessions // ignore: cast_nullable_to_non_nullable
              as List<ActiveSession>,
      publicKey: freezed == publicKey
          ? _self.publicKey
          : publicKey // ignore: cast_nullable_to_non_nullable
              as String?,
      privateKeyEncrypted: freezed == privateKeyEncrypted
          ? _self.privateKeyEncrypted
          : privateKeyEncrypted // ignore: cast_nullable_to_non_nullable
              as String?,
      keySalt: freezed == keySalt
          ? _self.keySalt
          : keySalt // ignore: cast_nullable_to_non_nullable
              as String?,
      encryptionSettings: null == encryptionSettings
          ? _self.encryptionSettings
          : encryptionSettings // ignore: cast_nullable_to_non_nullable
              as EncryptionSettings,
    ));
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrivacySettingsCopyWith<$Res> get privacySettings {
    return $PrivacySettingsCopyWith<$Res>(_self.privacySettings, (value) {
      return _then(_self.copyWith(privacySettings: value));
    });
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NotificationSettingsCopyWith<$Res> get notificationSettings {
    return $NotificationSettingsCopyWith<$Res>(_self.notificationSettings,
        (value) {
      return _then(_self.copyWith(notificationSettings: value));
    });
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SecuritySettingsCopyWith<$Res> get securitySettings {
    return $SecuritySettingsCopyWith<$Res>(_self.securitySettings, (value) {
      return _then(_self.copyWith(securitySettings: value));
    });
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EncryptionSettingsCopyWith<$Res> get encryptionSettings {
    return $EncryptionSettingsCopyWith<$Res>(_self.encryptionSettings, (value) {
      return _then(_self.copyWith(encryptionSettings: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
@HiveField(0)
class _User implements User {
  _User(
      {@HiveField(1) required this.id,
      @HiveField(2) required this.email,
      @HiveField(3) this.password,
      @HiveField(4) required this.username,
      @HiveField(5) required this.firstName,
      @HiveField(6) required this.lastName,
      @HiveField(7) this.phoneNumber,
      @HiveField(8) this.dateOfBirth,
      @HiveField(9) this.profilePicture,
      @HiveField(10) this.coverPhoto,
      @HiveField(11) this.bio,
      @HiveField(12) this.status = 'offline',
      @HiveField(13) required this.lastSeen,
      @HiveField(14) this.isVerified = false,
      @HiveField(15) this.verificationToken,
      @HiveField(16) this.resetPasswordToken,
      @HiveField(17) this.resetPasswordExpires,
      @HiveField(18) this.oauthProvider = null,
      @HiveField(19) this.oauthId,
      @HiveField(20) this.gender = null,
      @HiveField(21) this.language = 'en',
      @HiveField(22) this.country,
      @HiveField(23) required this.privacySettings,
      @HiveField(24) required this.notificationSettings,
      @HiveField(25) required this.securitySettings,
      @HiveField(26)
      @UserDeviceTokenConverter()
      required final List<DeviceToken> deviceTokens,
      @HiveField(27) final List<String> subscribedTopics = const [],
      @HiveField(28) final List<String> contacts = const [],
      @HiveField(29) final List<String> blockedUsers = const [],
      @HiveField(30) final List<String> groups = const [],
      @HiveField(31) final List<String> callHistory = const [],
      @HiveField(32) required this.createdAt,
      @HiveField(33) required this.updatedAt,
      @HiveField(34) this.isLocked = false,
      @HiveField(35) this.lockUntil,
      @HiveField(36) this.lockReason = null,
      @HiveField(37) this.lockCount = 0,
      @HiveField(38) this.twoFactorEnabled = false,
      @HiveField(39) this.twoFactorSecret,
      @HiveField(40) final List<String> twoFactorBackupCodes = const [],
      @HiveField(41)
      @UserCredentialConverter()
      required final List<Credential> credentials,
      @HiveField(42)
      @UserActiveSessionConverter()
      required final List<ActiveSession> activeSessions,
      @HiveField(43) this.publicKey,
      @HiveField(44) this.privateKeyEncrypted,
      @HiveField(45) this.keySalt,
      @HiveField(46) required this.encryptionSettings})
      : _deviceTokens = deviceTokens,
        _subscribedTopics = subscribedTopics,
        _contacts = contacts,
        _blockedUsers = blockedUsers,
        _groups = groups,
        _callHistory = callHistory,
        _twoFactorBackupCodes = twoFactorBackupCodes,
        _credentials = credentials,
        _activeSessions = activeSessions;
  factory _User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  @override
  @HiveField(1)
  final String? id;
  @override
  @HiveField(2)
  final String email;
  @override
  @HiveField(3)
  final String? password;
  @override
  @HiveField(4)
  final String username;
  @override
  @HiveField(5)
  final String firstName;
  @override
  @HiveField(6)
  final String lastName;
  @override
  @HiveField(7)
  final String? phoneNumber;
  @override
  @HiveField(8)
  final DateTime? dateOfBirth;
  @override
  @HiveField(9)
  final String? profilePicture;
  @override
  @HiveField(10)
  final String? coverPhoto;
  @override
  @HiveField(11)
  final String? bio;
  @override
  @JsonKey()
  @HiveField(12)
  final String status;
  @override
  @HiveField(13)
  final DateTime lastSeen;
  @override
  @JsonKey()
  @HiveField(14)
  final bool isVerified;
  @override
  @HiveField(15)
  final String? verificationToken;
  @override
  @HiveField(16)
  final String? resetPasswordToken;
  @override
  @HiveField(17)
  final DateTime? resetPasswordExpires;
  @override
  @JsonKey()
  @HiveField(18)
  final String? oauthProvider;
  @override
  @HiveField(19)
  final String? oauthId;
  @override
  @JsonKey()
  @HiveField(20)
  final String? gender;
  @override
  @JsonKey()
  @HiveField(21)
  final String language;
  @override
  @HiveField(22)
  final String? country;
  @override
  @HiveField(23)
  final PrivacySettings privacySettings;
  @override
  @HiveField(24)
  final NotificationSettings notificationSettings;
  @override
  @HiveField(25)
  final SecuritySettings securitySettings;
  final List<DeviceToken> _deviceTokens;
  @override
  @HiveField(26)
  @UserDeviceTokenConverter()
  List<DeviceToken> get deviceTokens {
    if (_deviceTokens is EqualUnmodifiableListView) return _deviceTokens;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_deviceTokens);
  }

  final List<String> _subscribedTopics;
  @override
  @JsonKey()
  @HiveField(27)
  List<String> get subscribedTopics {
    if (_subscribedTopics is EqualUnmodifiableListView)
      return _subscribedTopics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_subscribedTopics);
  }

  final List<String> _contacts;
  @override
  @JsonKey()
  @HiveField(28)
  List<String> get contacts {
    if (_contacts is EqualUnmodifiableListView) return _contacts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_contacts);
  }

  final List<String> _blockedUsers;
  @override
  @JsonKey()
  @HiveField(29)
  List<String> get blockedUsers {
    if (_blockedUsers is EqualUnmodifiableListView) return _blockedUsers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_blockedUsers);
  }

  final List<String> _groups;
  @override
  @JsonKey()
  @HiveField(30)
  List<String> get groups {
    if (_groups is EqualUnmodifiableListView) return _groups;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_groups);
  }

  final List<String> _callHistory;
  @override
  @JsonKey()
  @HiveField(31)
  List<String> get callHistory {
    if (_callHistory is EqualUnmodifiableListView) return _callHistory;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_callHistory);
  }

  @override
  @HiveField(32)
  final DateTime createdAt;
  @override
  @HiveField(33)
  final DateTime updatedAt;
  @override
  @JsonKey()
  @HiveField(34)
  final bool isLocked;
  @override
  @HiveField(35)
  final DateTime? lockUntil;
  @override
  @JsonKey()
  @HiveField(36)
  final String? lockReason;
  @override
  @JsonKey()
  @HiveField(37)
  final int lockCount;
  @override
  @JsonKey()
  @HiveField(38)
  final bool twoFactorEnabled;
  @override
  @HiveField(39)
  final String? twoFactorSecret;
  final List<String> _twoFactorBackupCodes;
  @override
  @JsonKey()
  @HiveField(40)
  List<String> get twoFactorBackupCodes {
    if (_twoFactorBackupCodes is EqualUnmodifiableListView)
      return _twoFactorBackupCodes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_twoFactorBackupCodes);
  }

  final List<Credential> _credentials;
  @override
  @HiveField(41)
  @UserCredentialConverter()
  List<Credential> get credentials {
    if (_credentials is EqualUnmodifiableListView) return _credentials;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_credentials);
  }

  final List<ActiveSession> _activeSessions;
  @override
  @HiveField(42)
  @UserActiveSessionConverter()
  List<ActiveSession> get activeSessions {
    if (_activeSessions is EqualUnmodifiableListView) return _activeSessions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_activeSessions);
  }

  @override
  @HiveField(43)
  final String? publicKey;
  @override
  @HiveField(44)
  final String? privateKeyEncrypted;
  @override
  @HiveField(45)
  final String? keySalt;
  @override
  @HiveField(46)
  final EncryptionSettings encryptionSettings;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UserCopyWith<_User> get copyWith =>
      __$UserCopyWithImpl<_User>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UserToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _User &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.profilePicture, profilePicture) ||
                other.profilePicture == profilePicture) &&
            (identical(other.coverPhoto, coverPhoto) ||
                other.coverPhoto == coverPhoto) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.lastSeen, lastSeen) ||
                other.lastSeen == lastSeen) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.verificationToken, verificationToken) ||
                other.verificationToken == verificationToken) &&
            (identical(other.resetPasswordToken, resetPasswordToken) ||
                other.resetPasswordToken == resetPasswordToken) &&
            (identical(other.resetPasswordExpires, resetPasswordExpires) ||
                other.resetPasswordExpires == resetPasswordExpires) &&
            (identical(other.oauthProvider, oauthProvider) ||
                other.oauthProvider == oauthProvider) &&
            (identical(other.oauthId, oauthId) || other.oauthId == oauthId) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.country, country) || other.country == country) &&
            (identical(other.privacySettings, privacySettings) ||
                other.privacySettings == privacySettings) &&
            (identical(other.notificationSettings, notificationSettings) ||
                other.notificationSettings == notificationSettings) &&
            (identical(other.securitySettings, securitySettings) ||
                other.securitySettings == securitySettings) &&
            const DeepCollectionEquality()
                .equals(other._deviceTokens, _deviceTokens) &&
            const DeepCollectionEquality()
                .equals(other._subscribedTopics, _subscribedTopics) &&
            const DeepCollectionEquality().equals(other._contacts, _contacts) &&
            const DeepCollectionEquality()
                .equals(other._blockedUsers, _blockedUsers) &&
            const DeepCollectionEquality().equals(other._groups, _groups) &&
            const DeepCollectionEquality()
                .equals(other._callHistory, _callHistory) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.isLocked, isLocked) ||
                other.isLocked == isLocked) &&
            (identical(other.lockUntil, lockUntil) ||
                other.lockUntil == lockUntil) &&
            (identical(other.lockReason, lockReason) ||
                other.lockReason == lockReason) &&
            (identical(other.lockCount, lockCount) ||
                other.lockCount == lockCount) &&
            (identical(other.twoFactorEnabled, twoFactorEnabled) ||
                other.twoFactorEnabled == twoFactorEnabled) &&
            (identical(other.twoFactorSecret, twoFactorSecret) ||
                other.twoFactorSecret == twoFactorSecret) &&
            const DeepCollectionEquality()
                .equals(other._twoFactorBackupCodes, _twoFactorBackupCodes) &&
            const DeepCollectionEquality()
                .equals(other._credentials, _credentials) &&
            const DeepCollectionEquality()
                .equals(other._activeSessions, _activeSessions) &&
            (identical(other.publicKey, publicKey) ||
                other.publicKey == publicKey) &&
            (identical(other.privateKeyEncrypted, privateKeyEncrypted) ||
                other.privateKeyEncrypted == privateKeyEncrypted) &&
            (identical(other.keySalt, keySalt) || other.keySalt == keySalt) &&
            (identical(other.encryptionSettings, encryptionSettings) ||
                other.encryptionSettings == encryptionSettings));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        email,
        password,
        username,
        firstName,
        lastName,
        phoneNumber,
        dateOfBirth,
        profilePicture,
        coverPhoto,
        bio,
        status,
        lastSeen,
        isVerified,
        verificationToken,
        resetPasswordToken,
        resetPasswordExpires,
        oauthProvider,
        oauthId,
        gender,
        language,
        country,
        privacySettings,
        notificationSettings,
        securitySettings,
        const DeepCollectionEquality().hash(_deviceTokens),
        const DeepCollectionEquality().hash(_subscribedTopics),
        const DeepCollectionEquality().hash(_contacts),
        const DeepCollectionEquality().hash(_blockedUsers),
        const DeepCollectionEquality().hash(_groups),
        const DeepCollectionEquality().hash(_callHistory),
        createdAt,
        updatedAt,
        isLocked,
        lockUntil,
        lockReason,
        lockCount,
        twoFactorEnabled,
        twoFactorSecret,
        const DeepCollectionEquality().hash(_twoFactorBackupCodes),
        const DeepCollectionEquality().hash(_credentials),
        const DeepCollectionEquality().hash(_activeSessions),
        publicKey,
        privateKeyEncrypted,
        keySalt,
        encryptionSettings
      ]);

  @override
  String toString() {
    return 'User(id: $id, email: $email, password: $password, username: $username, firstName: $firstName, lastName: $lastName, phoneNumber: $phoneNumber, dateOfBirth: $dateOfBirth, profilePicture: $profilePicture, coverPhoto: $coverPhoto, bio: $bio, status: $status, lastSeen: $lastSeen, isVerified: $isVerified, verificationToken: $verificationToken, resetPasswordToken: $resetPasswordToken, resetPasswordExpires: $resetPasswordExpires, oauthProvider: $oauthProvider, oauthId: $oauthId, gender: $gender, language: $language, country: $country, privacySettings: $privacySettings, notificationSettings: $notificationSettings, securitySettings: $securitySettings, deviceTokens: $deviceTokens, subscribedTopics: $subscribedTopics, contacts: $contacts, blockedUsers: $blockedUsers, groups: $groups, callHistory: $callHistory, createdAt: $createdAt, updatedAt: $updatedAt, isLocked: $isLocked, lockUntil: $lockUntil, lockReason: $lockReason, lockCount: $lockCount, twoFactorEnabled: $twoFactorEnabled, twoFactorSecret: $twoFactorSecret, twoFactorBackupCodes: $twoFactorBackupCodes, credentials: $credentials, activeSessions: $activeSessions, publicKey: $publicKey, privateKeyEncrypted: $privateKeyEncrypted, keySalt: $keySalt, encryptionSettings: $encryptionSettings)';
  }
}

/// @nodoc
abstract mixin class _$UserCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$UserCopyWith(_User value, $Res Function(_User) _then) =
      __$UserCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@HiveField(1) String? id,
      @HiveField(2) String email,
      @HiveField(3) String? password,
      @HiveField(4) String username,
      @HiveField(5) String firstName,
      @HiveField(6) String lastName,
      @HiveField(7) String? phoneNumber,
      @HiveField(8) DateTime? dateOfBirth,
      @HiveField(9) String? profilePicture,
      @HiveField(10) String? coverPhoto,
      @HiveField(11) String? bio,
      @HiveField(12) String status,
      @HiveField(13) DateTime lastSeen,
      @HiveField(14) bool isVerified,
      @HiveField(15) String? verificationToken,
      @HiveField(16) String? resetPasswordToken,
      @HiveField(17) DateTime? resetPasswordExpires,
      @HiveField(18) String? oauthProvider,
      @HiveField(19) String? oauthId,
      @HiveField(20) String? gender,
      @HiveField(21) String language,
      @HiveField(22) String? country,
      @HiveField(23) PrivacySettings privacySettings,
      @HiveField(24) NotificationSettings notificationSettings,
      @HiveField(25) SecuritySettings securitySettings,
      @HiveField(26) @UserDeviceTokenConverter() List<DeviceToken> deviceTokens,
      @HiveField(27) List<String> subscribedTopics,
      @HiveField(28) List<String> contacts,
      @HiveField(29) List<String> blockedUsers,
      @HiveField(30) List<String> groups,
      @HiveField(31) List<String> callHistory,
      @HiveField(32) DateTime createdAt,
      @HiveField(33) DateTime updatedAt,
      @HiveField(34) bool isLocked,
      @HiveField(35) DateTime? lockUntil,
      @HiveField(36) String? lockReason,
      @HiveField(37) int lockCount,
      @HiveField(38) bool twoFactorEnabled,
      @HiveField(39) String? twoFactorSecret,
      @HiveField(40) List<String> twoFactorBackupCodes,
      @HiveField(41) @UserCredentialConverter() List<Credential> credentials,
      @HiveField(42)
      @UserActiveSessionConverter()
      List<ActiveSession> activeSessions,
      @HiveField(43) String? publicKey,
      @HiveField(44) String? privateKeyEncrypted,
      @HiveField(45) String? keySalt,
      @HiveField(46) EncryptionSettings encryptionSettings});

  @override
  $PrivacySettingsCopyWith<$Res> get privacySettings;
  @override
  $NotificationSettingsCopyWith<$Res> get notificationSettings;
  @override
  $SecuritySettingsCopyWith<$Res> get securitySettings;
  @override
  $EncryptionSettingsCopyWith<$Res> get encryptionSettings;
}

/// @nodoc
class __$UserCopyWithImpl<$Res> implements _$UserCopyWith<$Res> {
  __$UserCopyWithImpl(this._self, this._then);

  final _User _self;
  final $Res Function(_User) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = freezed,
    Object? email = null,
    Object? password = freezed,
    Object? username = null,
    Object? firstName = null,
    Object? lastName = null,
    Object? phoneNumber = freezed,
    Object? dateOfBirth = freezed,
    Object? profilePicture = freezed,
    Object? coverPhoto = freezed,
    Object? bio = freezed,
    Object? status = null,
    Object? lastSeen = null,
    Object? isVerified = null,
    Object? verificationToken = freezed,
    Object? resetPasswordToken = freezed,
    Object? resetPasswordExpires = freezed,
    Object? oauthProvider = freezed,
    Object? oauthId = freezed,
    Object? gender = freezed,
    Object? language = null,
    Object? country = freezed,
    Object? privacySettings = null,
    Object? notificationSettings = null,
    Object? securitySettings = null,
    Object? deviceTokens = null,
    Object? subscribedTopics = null,
    Object? contacts = null,
    Object? blockedUsers = null,
    Object? groups = null,
    Object? callHistory = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? isLocked = null,
    Object? lockUntil = freezed,
    Object? lockReason = freezed,
    Object? lockCount = null,
    Object? twoFactorEnabled = null,
    Object? twoFactorSecret = freezed,
    Object? twoFactorBackupCodes = null,
    Object? credentials = null,
    Object? activeSessions = null,
    Object? publicKey = freezed,
    Object? privateKeyEncrypted = freezed,
    Object? keySalt = freezed,
    Object? encryptionSettings = null,
  }) {
    return _then(_User(
      id: freezed == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: freezed == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String?,
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      firstName: null == firstName
          ? _self.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _self.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      phoneNumber: freezed == phoneNumber
          ? _self.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      dateOfBirth: freezed == dateOfBirth
          ? _self.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      profilePicture: freezed == profilePicture
          ? _self.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
              as String?,
      coverPhoto: freezed == coverPhoto
          ? _self.coverPhoto
          : coverPhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      bio: freezed == bio
          ? _self.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String?,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      lastSeen: null == lastSeen
          ? _self.lastSeen
          : lastSeen // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isVerified: null == isVerified
          ? _self.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      verificationToken: freezed == verificationToken
          ? _self.verificationToken
          : verificationToken // ignore: cast_nullable_to_non_nullable
              as String?,
      resetPasswordToken: freezed == resetPasswordToken
          ? _self.resetPasswordToken
          : resetPasswordToken // ignore: cast_nullable_to_non_nullable
              as String?,
      resetPasswordExpires: freezed == resetPasswordExpires
          ? _self.resetPasswordExpires
          : resetPasswordExpires // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      oauthProvider: freezed == oauthProvider
          ? _self.oauthProvider
          : oauthProvider // ignore: cast_nullable_to_non_nullable
              as String?,
      oauthId: freezed == oauthId
          ? _self.oauthId
          : oauthId // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _self.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      language: null == language
          ? _self.language
          : language // ignore: cast_nullable_to_non_nullable
              as String,
      country: freezed == country
          ? _self.country
          : country // ignore: cast_nullable_to_non_nullable
              as String?,
      privacySettings: null == privacySettings
          ? _self.privacySettings
          : privacySettings // ignore: cast_nullable_to_non_nullable
              as PrivacySettings,
      notificationSettings: null == notificationSettings
          ? _self.notificationSettings
          : notificationSettings // ignore: cast_nullable_to_non_nullable
              as NotificationSettings,
      securitySettings: null == securitySettings
          ? _self.securitySettings
          : securitySettings // ignore: cast_nullable_to_non_nullable
              as SecuritySettings,
      deviceTokens: null == deviceTokens
          ? _self._deviceTokens
          : deviceTokens // ignore: cast_nullable_to_non_nullable
              as List<DeviceToken>,
      subscribedTopics: null == subscribedTopics
          ? _self._subscribedTopics
          : subscribedTopics // ignore: cast_nullable_to_non_nullable
              as List<String>,
      contacts: null == contacts
          ? _self._contacts
          : contacts // ignore: cast_nullable_to_non_nullable
              as List<String>,
      blockedUsers: null == blockedUsers
          ? _self._blockedUsers
          : blockedUsers // ignore: cast_nullable_to_non_nullable
              as List<String>,
      groups: null == groups
          ? _self._groups
          : groups // ignore: cast_nullable_to_non_nullable
              as List<String>,
      callHistory: null == callHistory
          ? _self._callHistory
          : callHistory // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isLocked: null == isLocked
          ? _self.isLocked
          : isLocked // ignore: cast_nullable_to_non_nullable
              as bool,
      lockUntil: freezed == lockUntil
          ? _self.lockUntil
          : lockUntil // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lockReason: freezed == lockReason
          ? _self.lockReason
          : lockReason // ignore: cast_nullable_to_non_nullable
              as String?,
      lockCount: null == lockCount
          ? _self.lockCount
          : lockCount // ignore: cast_nullable_to_non_nullable
              as int,
      twoFactorEnabled: null == twoFactorEnabled
          ? _self.twoFactorEnabled
          : twoFactorEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      twoFactorSecret: freezed == twoFactorSecret
          ? _self.twoFactorSecret
          : twoFactorSecret // ignore: cast_nullable_to_non_nullable
              as String?,
      twoFactorBackupCodes: null == twoFactorBackupCodes
          ? _self._twoFactorBackupCodes
          : twoFactorBackupCodes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      credentials: null == credentials
          ? _self._credentials
          : credentials // ignore: cast_nullable_to_non_nullable
              as List<Credential>,
      activeSessions: null == activeSessions
          ? _self._activeSessions
          : activeSessions // ignore: cast_nullable_to_non_nullable
              as List<ActiveSession>,
      publicKey: freezed == publicKey
          ? _self.publicKey
          : publicKey // ignore: cast_nullable_to_non_nullable
              as String?,
      privateKeyEncrypted: freezed == privateKeyEncrypted
          ? _self.privateKeyEncrypted
          : privateKeyEncrypted // ignore: cast_nullable_to_non_nullable
              as String?,
      keySalt: freezed == keySalt
          ? _self.keySalt
          : keySalt // ignore: cast_nullable_to_non_nullable
              as String?,
      encryptionSettings: null == encryptionSettings
          ? _self.encryptionSettings
          : encryptionSettings // ignore: cast_nullable_to_non_nullable
              as EncryptionSettings,
    ));
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PrivacySettingsCopyWith<$Res> get privacySettings {
    return $PrivacySettingsCopyWith<$Res>(_self.privacySettings, (value) {
      return _then(_self.copyWith(privacySettings: value));
    });
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NotificationSettingsCopyWith<$Res> get notificationSettings {
    return $NotificationSettingsCopyWith<$Res>(_self.notificationSettings,
        (value) {
      return _then(_self.copyWith(notificationSettings: value));
    });
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SecuritySettingsCopyWith<$Res> get securitySettings {
    return $SecuritySettingsCopyWith<$Res>(_self.securitySettings, (value) {
      return _then(_self.copyWith(securitySettings: value));
    });
  }

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EncryptionSettingsCopyWith<$Res> get encryptionSettings {
    return $EncryptionSettingsCopyWith<$Res>(_self.encryptionSettings, (value) {
      return _then(_self.copyWith(encryptionSettings: value));
    });
  }
}

// dart format on
