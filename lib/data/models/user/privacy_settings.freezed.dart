// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'privacy_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PrivacySettings {
  @HiveField(1)
  String get lastSeen;
  @HiveField(2)
  String get profilePhoto;
  @HiveField(3)
  String get status;
  @HiveField(4)
  bool get readReceipts;
  @HiveField(5)
  bool get typingIndicators;
  @HiveField(6)
  bool get onlineStatus;

  /// Create a copy of PrivacySettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PrivacySettingsCopyWith<PrivacySettings> get copyWith =>
      _$PrivacySettingsCopyWithImpl<PrivacySettings>(
          this as PrivacySettings, _$identity);

  /// Serializes this PrivacySettings to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PrivacySettings &&
            (identical(other.lastSeen, lastSeen) ||
                other.lastSeen == lastSeen) &&
            (identical(other.profilePhoto, profilePhoto) ||
                other.profilePhoto == profilePhoto) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.readReceipts, readReceipts) ||
                other.readReceipts == readReceipts) &&
            (identical(other.typingIndicators, typingIndicators) ||
                other.typingIndicators == typingIndicators) &&
            (identical(other.onlineStatus, onlineStatus) ||
                other.onlineStatus == onlineStatus));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, lastSeen, profilePhoto, status,
      readReceipts, typingIndicators, onlineStatus);

  @override
  String toString() {
    return 'PrivacySettings(lastSeen: $lastSeen, profilePhoto: $profilePhoto, status: $status, readReceipts: $readReceipts, typingIndicators: $typingIndicators, onlineStatus: $onlineStatus)';
  }
}

/// @nodoc
abstract mixin class $PrivacySettingsCopyWith<$Res> {
  factory $PrivacySettingsCopyWith(
          PrivacySettings value, $Res Function(PrivacySettings) _then) =
      _$PrivacySettingsCopyWithImpl;
  @useResult
  $Res call(
      {@HiveField(1) String lastSeen,
      @HiveField(2) String profilePhoto,
      @HiveField(3) String status,
      @HiveField(4) bool readReceipts,
      @HiveField(5) bool typingIndicators,
      @HiveField(6) bool onlineStatus});
}

/// @nodoc
class _$PrivacySettingsCopyWithImpl<$Res>
    implements $PrivacySettingsCopyWith<$Res> {
  _$PrivacySettingsCopyWithImpl(this._self, this._then);

  final PrivacySettings _self;
  final $Res Function(PrivacySettings) _then;

  /// Create a copy of PrivacySettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lastSeen = null,
    Object? profilePhoto = null,
    Object? status = null,
    Object? readReceipts = null,
    Object? typingIndicators = null,
    Object? onlineStatus = null,
  }) {
    return _then(_self.copyWith(
      lastSeen: null == lastSeen
          ? _self.lastSeen
          : lastSeen // ignore: cast_nullable_to_non_nullable
              as String,
      profilePhoto: null == profilePhoto
          ? _self.profilePhoto
          : profilePhoto // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      readReceipts: null == readReceipts
          ? _self.readReceipts
          : readReceipts // ignore: cast_nullable_to_non_nullable
              as bool,
      typingIndicators: null == typingIndicators
          ? _self.typingIndicators
          : typingIndicators // ignore: cast_nullable_to_non_nullable
              as bool,
      onlineStatus: null == onlineStatus
          ? _self.onlineStatus
          : onlineStatus // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveField(0)
class _PrivacySettings implements PrivacySettings {
  const _PrivacySettings(
      {@HiveField(1) this.lastSeen = 'everyone',
      @HiveField(2) this.profilePhoto = 'everyone',
      @HiveField(3) this.status = 'everyone',
      @HiveField(4) this.readReceipts = true,
      @HiveField(5) this.typingIndicators = true,
      @HiveField(6) this.onlineStatus = true});
  factory _PrivacySettings.fromJson(Map<String, dynamic> json) =>
      _$PrivacySettingsFromJson(json);

  @override
  @JsonKey()
  @HiveField(1)
  final String lastSeen;
  @override
  @JsonKey()
  @HiveField(2)
  final String profilePhoto;
  @override
  @JsonKey()
  @HiveField(3)
  final String status;
  @override
  @JsonKey()
  @HiveField(4)
  final bool readReceipts;
  @override
  @JsonKey()
  @HiveField(5)
  final bool typingIndicators;
  @override
  @JsonKey()
  @HiveField(6)
  final bool onlineStatus;

  /// Create a copy of PrivacySettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PrivacySettingsCopyWith<_PrivacySettings> get copyWith =>
      __$PrivacySettingsCopyWithImpl<_PrivacySettings>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PrivacySettingsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PrivacySettings &&
            (identical(other.lastSeen, lastSeen) ||
                other.lastSeen == lastSeen) &&
            (identical(other.profilePhoto, profilePhoto) ||
                other.profilePhoto == profilePhoto) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.readReceipts, readReceipts) ||
                other.readReceipts == readReceipts) &&
            (identical(other.typingIndicators, typingIndicators) ||
                other.typingIndicators == typingIndicators) &&
            (identical(other.onlineStatus, onlineStatus) ||
                other.onlineStatus == onlineStatus));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, lastSeen, profilePhoto, status,
      readReceipts, typingIndicators, onlineStatus);

  @override
  String toString() {
    return 'PrivacySettings(lastSeen: $lastSeen, profilePhoto: $profilePhoto, status: $status, readReceipts: $readReceipts, typingIndicators: $typingIndicators, onlineStatus: $onlineStatus)';
  }
}

/// @nodoc
abstract mixin class _$PrivacySettingsCopyWith<$Res>
    implements $PrivacySettingsCopyWith<$Res> {
  factory _$PrivacySettingsCopyWith(
          _PrivacySettings value, $Res Function(_PrivacySettings) _then) =
      __$PrivacySettingsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@HiveField(1) String lastSeen,
      @HiveField(2) String profilePhoto,
      @HiveField(3) String status,
      @HiveField(4) bool readReceipts,
      @HiveField(5) bool typingIndicators,
      @HiveField(6) bool onlineStatus});
}

/// @nodoc
class __$PrivacySettingsCopyWithImpl<$Res>
    implements _$PrivacySettingsCopyWith<$Res> {
  __$PrivacySettingsCopyWithImpl(this._self, this._then);

  final _PrivacySettings _self;
  final $Res Function(_PrivacySettings) _then;

  /// Create a copy of PrivacySettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lastSeen = null,
    Object? profilePhoto = null,
    Object? status = null,
    Object? readReceipts = null,
    Object? typingIndicators = null,
    Object? onlineStatus = null,
  }) {
    return _then(_PrivacySettings(
      lastSeen: null == lastSeen
          ? _self.lastSeen
          : lastSeen // ignore: cast_nullable_to_non_nullable
              as String,
      profilePhoto: null == profilePhoto
          ? _self.profilePhoto
          : profilePhoto // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      readReceipts: null == readReceipts
          ? _self.readReceipts
          : readReceipts // ignore: cast_nullable_to_non_nullable
              as bool,
      typingIndicators: null == typingIndicators
          ? _self.typingIndicators
          : typingIndicators // ignore: cast_nullable_to_non_nullable
              as bool,
      onlineStatus: null == onlineStatus
          ? _self.onlineStatus
          : onlineStatus // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
