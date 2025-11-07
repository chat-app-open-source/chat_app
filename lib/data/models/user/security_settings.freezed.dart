// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'security_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SecuritySettings {
  @HiveField(1)
  bool get loginAlerts;
  @HiveField(2)
  bool get passwordChangeAlerts;
  @HiveField(3)
  bool get newDeviceAlerts;
  @HiveField(4)
  bool get suspiciousActivityAlerts;
  @HiveField(5)
  bool get biometricLogin;
  @HiveField(6)
  bool get e2eEncryption;

  /// Create a copy of SecuritySettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SecuritySettingsCopyWith<SecuritySettings> get copyWith =>
      _$SecuritySettingsCopyWithImpl<SecuritySettings>(
          this as SecuritySettings, _$identity);

  /// Serializes this SecuritySettings to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SecuritySettings &&
            (identical(other.loginAlerts, loginAlerts) ||
                other.loginAlerts == loginAlerts) &&
            (identical(other.passwordChangeAlerts, passwordChangeAlerts) ||
                other.passwordChangeAlerts == passwordChangeAlerts) &&
            (identical(other.newDeviceAlerts, newDeviceAlerts) ||
                other.newDeviceAlerts == newDeviceAlerts) &&
            (identical(
                    other.suspiciousActivityAlerts, suspiciousActivityAlerts) ||
                other.suspiciousActivityAlerts == suspiciousActivityAlerts) &&
            (identical(other.biometricLogin, biometricLogin) ||
                other.biometricLogin == biometricLogin) &&
            (identical(other.e2eEncryption, e2eEncryption) ||
                other.e2eEncryption == e2eEncryption));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      loginAlerts,
      passwordChangeAlerts,
      newDeviceAlerts,
      suspiciousActivityAlerts,
      biometricLogin,
      e2eEncryption);

  @override
  String toString() {
    return 'SecuritySettings(loginAlerts: $loginAlerts, passwordChangeAlerts: $passwordChangeAlerts, newDeviceAlerts: $newDeviceAlerts, suspiciousActivityAlerts: $suspiciousActivityAlerts, biometricLogin: $biometricLogin, e2eEncryption: $e2eEncryption)';
  }
}

/// @nodoc
abstract mixin class $SecuritySettingsCopyWith<$Res> {
  factory $SecuritySettingsCopyWith(
          SecuritySettings value, $Res Function(SecuritySettings) _then) =
      _$SecuritySettingsCopyWithImpl;
  @useResult
  $Res call(
      {@HiveField(1) bool loginAlerts,
      @HiveField(2) bool passwordChangeAlerts,
      @HiveField(3) bool newDeviceAlerts,
      @HiveField(4) bool suspiciousActivityAlerts,
      @HiveField(5) bool biometricLogin,
      @HiveField(6) bool e2eEncryption});
}

/// @nodoc
class _$SecuritySettingsCopyWithImpl<$Res>
    implements $SecuritySettingsCopyWith<$Res> {
  _$SecuritySettingsCopyWithImpl(this._self, this._then);

  final SecuritySettings _self;
  final $Res Function(SecuritySettings) _then;

  /// Create a copy of SecuritySettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? loginAlerts = null,
    Object? passwordChangeAlerts = null,
    Object? newDeviceAlerts = null,
    Object? suspiciousActivityAlerts = null,
    Object? biometricLogin = null,
    Object? e2eEncryption = null,
  }) {
    return _then(_self.copyWith(
      loginAlerts: null == loginAlerts
          ? _self.loginAlerts
          : loginAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      passwordChangeAlerts: null == passwordChangeAlerts
          ? _self.passwordChangeAlerts
          : passwordChangeAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      newDeviceAlerts: null == newDeviceAlerts
          ? _self.newDeviceAlerts
          : newDeviceAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      suspiciousActivityAlerts: null == suspiciousActivityAlerts
          ? _self.suspiciousActivityAlerts
          : suspiciousActivityAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      biometricLogin: null == biometricLogin
          ? _self.biometricLogin
          : biometricLogin // ignore: cast_nullable_to_non_nullable
              as bool,
      e2eEncryption: null == e2eEncryption
          ? _self.e2eEncryption
          : e2eEncryption // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveField(0)
class _SecuritySettings implements SecuritySettings {
  const _SecuritySettings(
      {@HiveField(1) this.loginAlerts = true,
      @HiveField(2) this.passwordChangeAlerts = true,
      @HiveField(3) this.newDeviceAlerts = true,
      @HiveField(4) this.suspiciousActivityAlerts = true,
      @HiveField(5) this.biometricLogin = false,
      @HiveField(6) this.e2eEncryption = true});
  factory _SecuritySettings.fromJson(Map<String, dynamic> json) =>
      _$SecuritySettingsFromJson(json);

  @override
  @JsonKey()
  @HiveField(1)
  final bool loginAlerts;
  @override
  @JsonKey()
  @HiveField(2)
  final bool passwordChangeAlerts;
  @override
  @JsonKey()
  @HiveField(3)
  final bool newDeviceAlerts;
  @override
  @JsonKey()
  @HiveField(4)
  final bool suspiciousActivityAlerts;
  @override
  @JsonKey()
  @HiveField(5)
  final bool biometricLogin;
  @override
  @JsonKey()
  @HiveField(6)
  final bool e2eEncryption;

  /// Create a copy of SecuritySettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SecuritySettingsCopyWith<_SecuritySettings> get copyWith =>
      __$SecuritySettingsCopyWithImpl<_SecuritySettings>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SecuritySettingsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SecuritySettings &&
            (identical(other.loginAlerts, loginAlerts) ||
                other.loginAlerts == loginAlerts) &&
            (identical(other.passwordChangeAlerts, passwordChangeAlerts) ||
                other.passwordChangeAlerts == passwordChangeAlerts) &&
            (identical(other.newDeviceAlerts, newDeviceAlerts) ||
                other.newDeviceAlerts == newDeviceAlerts) &&
            (identical(
                    other.suspiciousActivityAlerts, suspiciousActivityAlerts) ||
                other.suspiciousActivityAlerts == suspiciousActivityAlerts) &&
            (identical(other.biometricLogin, biometricLogin) ||
                other.biometricLogin == biometricLogin) &&
            (identical(other.e2eEncryption, e2eEncryption) ||
                other.e2eEncryption == e2eEncryption));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      loginAlerts,
      passwordChangeAlerts,
      newDeviceAlerts,
      suspiciousActivityAlerts,
      biometricLogin,
      e2eEncryption);

  @override
  String toString() {
    return 'SecuritySettings(loginAlerts: $loginAlerts, passwordChangeAlerts: $passwordChangeAlerts, newDeviceAlerts: $newDeviceAlerts, suspiciousActivityAlerts: $suspiciousActivityAlerts, biometricLogin: $biometricLogin, e2eEncryption: $e2eEncryption)';
  }
}

/// @nodoc
abstract mixin class _$SecuritySettingsCopyWith<$Res>
    implements $SecuritySettingsCopyWith<$Res> {
  factory _$SecuritySettingsCopyWith(
          _SecuritySettings value, $Res Function(_SecuritySettings) _then) =
      __$SecuritySettingsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@HiveField(1) bool loginAlerts,
      @HiveField(2) bool passwordChangeAlerts,
      @HiveField(3) bool newDeviceAlerts,
      @HiveField(4) bool suspiciousActivityAlerts,
      @HiveField(5) bool biometricLogin,
      @HiveField(6) bool e2eEncryption});
}

/// @nodoc
class __$SecuritySettingsCopyWithImpl<$Res>
    implements _$SecuritySettingsCopyWith<$Res> {
  __$SecuritySettingsCopyWithImpl(this._self, this._then);

  final _SecuritySettings _self;
  final $Res Function(_SecuritySettings) _then;

  /// Create a copy of SecuritySettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? loginAlerts = null,
    Object? passwordChangeAlerts = null,
    Object? newDeviceAlerts = null,
    Object? suspiciousActivityAlerts = null,
    Object? biometricLogin = null,
    Object? e2eEncryption = null,
  }) {
    return _then(_SecuritySettings(
      loginAlerts: null == loginAlerts
          ? _self.loginAlerts
          : loginAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      passwordChangeAlerts: null == passwordChangeAlerts
          ? _self.passwordChangeAlerts
          : passwordChangeAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      newDeviceAlerts: null == newDeviceAlerts
          ? _self.newDeviceAlerts
          : newDeviceAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      suspiciousActivityAlerts: null == suspiciousActivityAlerts
          ? _self.suspiciousActivityAlerts
          : suspiciousActivityAlerts // ignore: cast_nullable_to_non_nullable
              as bool,
      biometricLogin: null == biometricLogin
          ? _self.biometricLogin
          : biometricLogin // ignore: cast_nullable_to_non_nullable
              as bool,
      e2eEncryption: null == e2eEncryption
          ? _self.e2eEncryption
          : e2eEncryption // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
