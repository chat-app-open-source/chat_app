// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'otp_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OTPRequest {
  String get email;
  String get otp;

  /// Create a copy of OTPRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OTPRequestCopyWith<OTPRequest> get copyWith =>
      _$OTPRequestCopyWithImpl<OTPRequest>(this as OTPRequest, _$identity);

  /// Serializes this OTPRequest to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OTPRequest &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.otp, otp) || other.otp == otp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, email, otp);

  @override
  String toString() {
    return 'OTPRequest(email: $email, otp: $otp)';
  }
}

/// @nodoc
abstract mixin class $OTPRequestCopyWith<$Res> {
  factory $OTPRequestCopyWith(
          OTPRequest value, $Res Function(OTPRequest) _then) =
      _$OTPRequestCopyWithImpl;
  @useResult
  $Res call({String email, String otp});
}

/// @nodoc
class _$OTPRequestCopyWithImpl<$Res> implements $OTPRequestCopyWith<$Res> {
  _$OTPRequestCopyWithImpl(this._self, this._then);

  final OTPRequest _self;
  final $Res Function(OTPRequest) _then;

  /// Create a copy of OTPRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? otp = null,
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _OTPRequest implements OTPRequest {
  const _OTPRequest({required this.email, required this.otp});
  factory _OTPRequest.fromJson(Map<String, dynamic> json) =>
      _$OTPRequestFromJson(json);

  @override
  final String email;
  @override
  final String otp;

  /// Create a copy of OTPRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OTPRequestCopyWith<_OTPRequest> get copyWith =>
      __$OTPRequestCopyWithImpl<_OTPRequest>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$OTPRequestToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OTPRequest &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.otp, otp) || other.otp == otp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, email, otp);

  @override
  String toString() {
    return 'OTPRequest(email: $email, otp: $otp)';
  }
}

/// @nodoc
abstract mixin class _$OTPRequestCopyWith<$Res>
    implements $OTPRequestCopyWith<$Res> {
  factory _$OTPRequestCopyWith(
          _OTPRequest value, $Res Function(_OTPRequest) _then) =
      __$OTPRequestCopyWithImpl;
  @override
  @useResult
  $Res call({String email, String otp});
}

/// @nodoc
class __$OTPRequestCopyWithImpl<$Res> implements _$OTPRequestCopyWith<$Res> {
  __$OTPRequestCopyWithImpl(this._self, this._then);

  final _OTPRequest _self;
  final $Res Function(_OTPRequest) _then;

  /// Create a copy of OTPRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? email = null,
    Object? otp = null,
  }) {
    return _then(_OTPRequest(
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      otp: null == otp
          ? _self.otp
          : otp // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
