// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signup_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SignupResponse {
  String get status;
  int get statusCode;
  String get message;
  SignupResponseData get data;
  Map<String, dynamic> get meta;
  String get timestamp;

  /// Create a copy of SignupResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SignupResponseCopyWith<SignupResponse> get copyWith =>
      _$SignupResponseCopyWithImpl<SignupResponse>(
          this as SignupResponse, _$identity);

  /// Serializes this SignupResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SignupResponse &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data) &&
            const DeepCollectionEquality().equals(other.meta, meta) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, statusCode, message,
      data, const DeepCollectionEquality().hash(meta), timestamp);

  @override
  String toString() {
    return 'SignupResponse(status: $status, statusCode: $statusCode, message: $message, data: $data, meta: $meta, timestamp: $timestamp)';
  }
}

/// @nodoc
abstract mixin class $SignupResponseCopyWith<$Res> {
  factory $SignupResponseCopyWith(
          SignupResponse value, $Res Function(SignupResponse) _then) =
      _$SignupResponseCopyWithImpl;
  @useResult
  $Res call(
      {String status,
      int statusCode,
      String message,
      SignupResponseData data,
      Map<String, dynamic> meta,
      String timestamp});

  $SignupResponseDataCopyWith<$Res> get data;
}

/// @nodoc
class _$SignupResponseCopyWithImpl<$Res>
    implements $SignupResponseCopyWith<$Res> {
  _$SignupResponseCopyWithImpl(this._self, this._then);

  final SignupResponse _self;
  final $Res Function(SignupResponse) _then;

  /// Create a copy of SignupResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? statusCode = null,
    Object? message = null,
    Object? data = null,
    Object? meta = null,
    Object? timestamp = null,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _self.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as SignupResponseData,
      meta: null == meta
          ? _self.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      timestamp: null == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of SignupResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SignupResponseDataCopyWith<$Res> get data {
    return $SignupResponseDataCopyWith<$Res>(_self.data, (value) {
      return _then(_self.copyWith(data: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _SignupResponse implements SignupResponse {
  const _SignupResponse(
      {required this.status,
      required this.statusCode,
      required this.message,
      required this.data,
      required final Map<String, dynamic> meta,
      required this.timestamp})
      : _meta = meta;
  factory _SignupResponse.fromJson(Map<String, dynamic> json) =>
      _$SignupResponseFromJson(json);

  @override
  final String status;
  @override
  final int statusCode;
  @override
  final String message;
  @override
  final SignupResponseData data;
  final Map<String, dynamic> _meta;
  @override
  Map<String, dynamic> get meta {
    if (_meta is EqualUnmodifiableMapView) return _meta;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_meta);
  }

  @override
  final String timestamp;

  /// Create a copy of SignupResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SignupResponseCopyWith<_SignupResponse> get copyWith =>
      __$SignupResponseCopyWithImpl<_SignupResponse>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SignupResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SignupResponse &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data) &&
            const DeepCollectionEquality().equals(other._meta, _meta) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, statusCode, message,
      data, const DeepCollectionEquality().hash(_meta), timestamp);

  @override
  String toString() {
    return 'SignupResponse(status: $status, statusCode: $statusCode, message: $message, data: $data, meta: $meta, timestamp: $timestamp)';
  }
}

/// @nodoc
abstract mixin class _$SignupResponseCopyWith<$Res>
    implements $SignupResponseCopyWith<$Res> {
  factory _$SignupResponseCopyWith(
          _SignupResponse value, $Res Function(_SignupResponse) _then) =
      __$SignupResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String status,
      int statusCode,
      String message,
      SignupResponseData data,
      Map<String, dynamic> meta,
      String timestamp});

  @override
  $SignupResponseDataCopyWith<$Res> get data;
}

/// @nodoc
class __$SignupResponseCopyWithImpl<$Res>
    implements _$SignupResponseCopyWith<$Res> {
  __$SignupResponseCopyWithImpl(this._self, this._then);

  final _SignupResponse _self;
  final $Res Function(_SignupResponse) _then;

  /// Create a copy of SignupResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? statusCode = null,
    Object? message = null,
    Object? data = null,
    Object? meta = null,
    Object? timestamp = null,
  }) {
    return _then(_SignupResponse(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _self.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as SignupResponseData,
      meta: null == meta
          ? _self._meta
          : meta // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      timestamp: null == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }

  /// Create a copy of SignupResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SignupResponseDataCopyWith<$Res> get data {
    return $SignupResponseDataCopyWith<$Res>(_self.data, (value) {
      return _then(_self.copyWith(data: value));
    });
  }
}

/// @nodoc
mixin _$SignupResponseData {
  SignupUser get user;
  bool get otpSent;

  /// Create a copy of SignupResponseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SignupResponseDataCopyWith<SignupResponseData> get copyWith =>
      _$SignupResponseDataCopyWithImpl<SignupResponseData>(
          this as SignupResponseData, _$identity);

  /// Serializes this SignupResponseData to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SignupResponseData &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.otpSent, otpSent) || other.otpSent == otpSent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, user, otpSent);

  @override
  String toString() {
    return 'SignupResponseData(user: $user, otpSent: $otpSent)';
  }
}

/// @nodoc
abstract mixin class $SignupResponseDataCopyWith<$Res> {
  factory $SignupResponseDataCopyWith(
          SignupResponseData value, $Res Function(SignupResponseData) _then) =
      _$SignupResponseDataCopyWithImpl;
  @useResult
  $Res call({SignupUser user, bool otpSent});

  $SignupUserCopyWith<$Res> get user;
}

/// @nodoc
class _$SignupResponseDataCopyWithImpl<$Res>
    implements $SignupResponseDataCopyWith<$Res> {
  _$SignupResponseDataCopyWithImpl(this._self, this._then);

  final SignupResponseData _self;
  final $Res Function(SignupResponseData) _then;

  /// Create a copy of SignupResponseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
    Object? otpSent = null,
  }) {
    return _then(_self.copyWith(
      user: null == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as SignupUser,
      otpSent: null == otpSent
          ? _self.otpSent
          : otpSent // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of SignupResponseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SignupUserCopyWith<$Res> get user {
    return $SignupUserCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _SignupResponseData implements SignupResponseData {
  const _SignupResponseData({required this.user, required this.otpSent});
  factory _SignupResponseData.fromJson(Map<String, dynamic> json) =>
      _$SignupResponseDataFromJson(json);

  @override
  final SignupUser user;
  @override
  final bool otpSent;

  /// Create a copy of SignupResponseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SignupResponseDataCopyWith<_SignupResponseData> get copyWith =>
      __$SignupResponseDataCopyWithImpl<_SignupResponseData>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SignupResponseDataToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SignupResponseData &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.otpSent, otpSent) || other.otpSent == otpSent));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, user, otpSent);

  @override
  String toString() {
    return 'SignupResponseData(user: $user, otpSent: $otpSent)';
  }
}

/// @nodoc
abstract mixin class _$SignupResponseDataCopyWith<$Res>
    implements $SignupResponseDataCopyWith<$Res> {
  factory _$SignupResponseDataCopyWith(
          _SignupResponseData value, $Res Function(_SignupResponseData) _then) =
      __$SignupResponseDataCopyWithImpl;
  @override
  @useResult
  $Res call({SignupUser user, bool otpSent});

  @override
  $SignupUserCopyWith<$Res> get user;
}

/// @nodoc
class __$SignupResponseDataCopyWithImpl<$Res>
    implements _$SignupResponseDataCopyWith<$Res> {
  __$SignupResponseDataCopyWithImpl(this._self, this._then);

  final _SignupResponseData _self;
  final $Res Function(_SignupResponseData) _then;

  /// Create a copy of SignupResponseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? user = null,
    Object? otpSent = null,
  }) {
    return _then(_SignupResponseData(
      user: null == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as SignupUser,
      otpSent: null == otpSent
          ? _self.otpSent
          : otpSent // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of SignupResponseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SignupUserCopyWith<$Res> get user {
    return $SignupUserCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// @nodoc
mixin _$SignupUser {
  String get id;
  String get email;
  String get username;

  /// Create a copy of SignupUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SignupUserCopyWith<SignupUser> get copyWith =>
      _$SignupUserCopyWithImpl<SignupUser>(this as SignupUser, _$identity);

  /// Serializes this SignupUser to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SignupUser &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.username, username) ||
                other.username == username));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, email, username);

  @override
  String toString() {
    return 'SignupUser(id: $id, email: $email, username: $username)';
  }
}

/// @nodoc
abstract mixin class $SignupUserCopyWith<$Res> {
  factory $SignupUserCopyWith(
          SignupUser value, $Res Function(SignupUser) _then) =
      _$SignupUserCopyWithImpl;
  @useResult
  $Res call({String id, String email, String username});
}

/// @nodoc
class _$SignupUserCopyWithImpl<$Res> implements $SignupUserCopyWith<$Res> {
  _$SignupUserCopyWithImpl(this._self, this._then);

  final SignupUser _self;
  final $Res Function(SignupUser) _then;

  /// Create a copy of SignupUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? username = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _SignupUser implements SignupUser {
  const _SignupUser(
      {required this.id, required this.email, required this.username});
  factory _SignupUser.fromJson(Map<String, dynamic> json) =>
      _$SignupUserFromJson(json);

  @override
  final String id;
  @override
  final String email;
  @override
  final String username;

  /// Create a copy of SignupUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SignupUserCopyWith<_SignupUser> get copyWith =>
      __$SignupUserCopyWithImpl<_SignupUser>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SignupUserToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SignupUser &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.username, username) ||
                other.username == username));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, email, username);

  @override
  String toString() {
    return 'SignupUser(id: $id, email: $email, username: $username)';
  }
}

/// @nodoc
abstract mixin class _$SignupUserCopyWith<$Res>
    implements $SignupUserCopyWith<$Res> {
  factory _$SignupUserCopyWith(
          _SignupUser value, $Res Function(_SignupUser) _then) =
      __$SignupUserCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String email, String username});
}

/// @nodoc
class __$SignupUserCopyWithImpl<$Res> implements _$SignupUserCopyWith<$Res> {
  __$SignupUserCopyWithImpl(this._self, this._then);

  final _SignupUser _self;
  final $Res Function(_SignupUser) _then;

  /// Create a copy of SignupUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? username = null,
  }) {
    return _then(_SignupUser(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _self.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      username: null == username
          ? _self.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
