// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resend_otp_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ResendOTPRequest {
  String get email;
  String get otpType;

  /// Create a copy of ResendOTPRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ResendOTPRequestCopyWith<ResendOTPRequest> get copyWith =>
      _$ResendOTPRequestCopyWithImpl<ResendOTPRequest>(
          this as ResendOTPRequest, _$identity);

  /// Serializes this ResendOTPRequest to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ResendOTPRequest &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.otpType, otpType) || other.otpType == otpType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, email, otpType);

  @override
  String toString() {
    return 'ResendOTPRequest(email: $email, otpType: $otpType)';
  }
}

/// @nodoc
abstract mixin class $ResendOTPRequestCopyWith<$Res> {
  factory $ResendOTPRequestCopyWith(
          ResendOTPRequest value, $Res Function(ResendOTPRequest) _then) =
      _$ResendOTPRequestCopyWithImpl;
  @useResult
  $Res call({String email, String otpType});
}

/// @nodoc
class _$ResendOTPRequestCopyWithImpl<$Res>
    implements $ResendOTPRequestCopyWith<$Res> {
  _$ResendOTPRequestCopyWithImpl(this._self, this._then);

  final ResendOTPRequest _self;
  final $Res Function(ResendOTPRequest) _then;

  /// Create a copy of ResendOTPRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? otpType = null,
  }) {
    return _then(_self.copyWith(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      otpType: null == otpType
          ? _self.otpType
          : otpType // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _ResendOTPRequest implements ResendOTPRequest {
  const _ResendOTPRequest({required this.email, required this.otpType});
  factory _ResendOTPRequest.fromJson(Map<String, dynamic> json) =>
      _$ResendOTPRequestFromJson(json);

  @override
  final String email;
  @override
  final String otpType;

  /// Create a copy of ResendOTPRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ResendOTPRequestCopyWith<_ResendOTPRequest> get copyWith =>
      __$ResendOTPRequestCopyWithImpl<_ResendOTPRequest>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ResendOTPRequestToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ResendOTPRequest &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.otpType, otpType) || other.otpType == otpType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, email, otpType);

  @override
  String toString() {
    return 'ResendOTPRequest(email: $email, otpType: $otpType)';
  }
}

/// @nodoc
abstract mixin class _$ResendOTPRequestCopyWith<$Res>
    implements $ResendOTPRequestCopyWith<$Res> {
  factory _$ResendOTPRequestCopyWith(
          _ResendOTPRequest value, $Res Function(_ResendOTPRequest) _then) =
      __$ResendOTPRequestCopyWithImpl;
  @override
  @useResult
  $Res call({String email, String otpType});
}

/// @nodoc
class __$ResendOTPRequestCopyWithImpl<$Res>
    implements _$ResendOTPRequestCopyWith<$Res> {
  __$ResendOTPRequestCopyWithImpl(this._self, this._then);

  final _ResendOTPRequest _self;
  final $Res Function(_ResendOTPRequest) _then;

  /// Create a copy of ResendOTPRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
    Object? otpType = null,
  }) {
    return _then(_ResendOTPRequest(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      otpType: null == otpType
          ? _self.otpType
          : otpType // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
