// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'otp_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OTPState {
  String get email;
  String get otp;
  String get password;
  List<String> get deviceTokens;
  bool get isLoading;
  bool get isVerified;
  String? get error;
  int? get resendCooldown;

  /// Create a copy of OTPState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OTPStateCopyWith<OTPState> get copyWith =>
      _$OTPStateCopyWithImpl<OTPState>(this as OTPState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OTPState &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.otp, otp) || other.otp == otp) &&
            (identical(other.password, password) ||
                other.password == password) &&
            const DeepCollectionEquality()
                .equals(other.deviceTokens, deviceTokens) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.resendCooldown, resendCooldown) ||
                other.resendCooldown == resendCooldown));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      email,
      otp,
      password,
      const DeepCollectionEquality().hash(deviceTokens),
      isLoading,
      isVerified,
      error,
      resendCooldown);

  @override
  String toString() {
    return 'OTPState(email: $email, otp: $otp, password: $password, deviceTokens: $deviceTokens, isLoading: $isLoading, isVerified: $isVerified, error: $error, resendCooldown: $resendCooldown)';
  }
}

/// @nodoc
abstract mixin class $OTPStateCopyWith<$Res> {
  factory $OTPStateCopyWith(OTPState value, $Res Function(OTPState) _then) =
      _$OTPStateCopyWithImpl;
  @useResult
  $Res call(
      {String email,
      String otp,
      String password,
      List<String> deviceTokens,
      bool isLoading,
      bool isVerified,
      String? error,
      int? resendCooldown});
}

/// @nodoc
class _$OTPStateCopyWithImpl<$Res> implements $OTPStateCopyWith<$Res> {
  _$OTPStateCopyWithImpl(this._self, this._then);

  final OTPState _self;
  final $Res Function(OTPState) _then;

  /// Create a copy of OTPState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? otp = null,
    Object? password = null,
    Object? deviceTokens = null,
    Object? isLoading = null,
    Object? isVerified = null,
    Object? error = freezed,
    Object? resendCooldown = freezed,
  }) {
    return _then(_self.copyWith(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      otp: null == otp
          ? _self.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      deviceTokens: null == deviceTokens
          ? _self.deviceTokens
          : deviceTokens // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isVerified: null == isVerified
          ? _self.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      resendCooldown: freezed == resendCooldown
          ? _self.resendCooldown
          : resendCooldown // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _OTPState extends OTPState {
  const _OTPState(
      {this.email = '',
      this.otp = '',
      this.password = '',
      final List<String> deviceTokens = const [],
      this.isLoading = false,
      this.isVerified = false,
      this.error,
      this.resendCooldown})
      : _deviceTokens = deviceTokens,
        super._();

  @override
  @JsonKey()
  final String email;
  @override
  @JsonKey()
  final String otp;
  @override
  @JsonKey()
  final String password;
  final List<String> _deviceTokens;
  @override
  @JsonKey()
  List<String> get deviceTokens {
    if (_deviceTokens is EqualUnmodifiableListView) return _deviceTokens;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_deviceTokens);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isVerified;
  @override
  final String? error;
  @override
  final int? resendCooldown;

  /// Create a copy of OTPState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OTPStateCopyWith<_OTPState> get copyWith =>
      __$OTPStateCopyWithImpl<_OTPState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OTPState &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.otp, otp) || other.otp == otp) &&
            (identical(other.password, password) ||
                other.password == password) &&
            const DeepCollectionEquality()
                .equals(other._deviceTokens, _deviceTokens) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.resendCooldown, resendCooldown) ||
                other.resendCooldown == resendCooldown));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      email,
      otp,
      password,
      const DeepCollectionEquality().hash(_deviceTokens),
      isLoading,
      isVerified,
      error,
      resendCooldown);

  @override
  String toString() {
    return 'OTPState(email: $email, otp: $otp, password: $password, deviceTokens: $deviceTokens, isLoading: $isLoading, isVerified: $isVerified, error: $error, resendCooldown: $resendCooldown)';
  }
}

/// @nodoc
abstract mixin class _$OTPStateCopyWith<$Res>
    implements $OTPStateCopyWith<$Res> {
  factory _$OTPStateCopyWith(_OTPState value, $Res Function(_OTPState) _then) =
      __$OTPStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String email,
      String otp,
      String password,
      List<String> deviceTokens,
      bool isLoading,
      bool isVerified,
      String? error,
      int? resendCooldown});
}

/// @nodoc
class __$OTPStateCopyWithImpl<$Res> implements _$OTPStateCopyWith<$Res> {
  __$OTPStateCopyWithImpl(this._self, this._then);

  final _OTPState _self;
  final $Res Function(_OTPState) _then;

  /// Create a copy of OTPState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
    Object? otp = null,
    Object? password = null,
    Object? deviceTokens = null,
    Object? isLoading = null,
    Object? isVerified = null,
    Object? error = freezed,
    Object? resendCooldown = freezed,
  }) {
    return _then(_OTPState(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      otp: null == otp
          ? _self.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _self.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      deviceTokens: null == deviceTokens
          ? _self._deviceTokens
          : deviceTokens // ignore: cast_nullable_to_non_nullable
              as List<String>,
      isLoading: null == isLoading
          ? _self.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isVerified: null == isVerified
          ? _self.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool,
      error: freezed == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
      resendCooldown: freezed == resendCooldown
          ? _self.resendCooldown
          : resendCooldown // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

// dart format on
