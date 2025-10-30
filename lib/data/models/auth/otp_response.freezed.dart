// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'otp_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OTPResponse {
  String get status;
  int get statusCode;
  String get message;
  OTPResponseData get data;
  Map<String, dynamic> get meta;
  String get timestamp;

  /// Create a copy of OTPResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OTPResponseCopyWith<OTPResponse> get copyWith =>
      _$OTPResponseCopyWithImpl<OTPResponse>(this as OTPResponse, _$identity);

  /// Serializes this OTPResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OTPResponse &&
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
    return 'OTPResponse(status: $status, statusCode: $statusCode, message: $message, data: $data, meta: $meta, timestamp: $timestamp)';
  }
}

/// @nodoc
abstract mixin class $OTPResponseCopyWith<$Res> {
  factory $OTPResponseCopyWith(
          OTPResponse value, $Res Function(OTPResponse) _then) =
      _$OTPResponseCopyWithImpl;
  @useResult
  $Res call(
      {String status,
      int statusCode,
      String message,
      OTPResponseData data,
      Map<String, dynamic> meta,
      String timestamp});

  $OTPResponseDataCopyWith<$Res> get data;
}

/// @nodoc
class _$OTPResponseCopyWithImpl<$Res> implements $OTPResponseCopyWith<$Res> {
  _$OTPResponseCopyWithImpl(this._self, this._then);

  final OTPResponse _self;
  final $Res Function(OTPResponse) _then;

  /// Create a copy of OTPResponse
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
              as OTPResponseData,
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

  /// Create a copy of OTPResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OTPResponseDataCopyWith<$Res> get data {
    return $OTPResponseDataCopyWith<$Res>(_self.data, (value) {
      return _then(_self.copyWith(data: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _OTPResponse implements OTPResponse {
  const _OTPResponse(
      {required this.status,
      required this.statusCode,
      required this.message,
      required this.data,
      required final Map<String, dynamic> meta,
      required this.timestamp})
      : _meta = meta;
  factory _OTPResponse.fromJson(Map<String, dynamic> json) =>
      _$OTPResponseFromJson(json);

  @override
  final String status;
  @override
  final int statusCode;
  @override
  final String message;
  @override
  final OTPResponseData data;
  final Map<String, dynamic> _meta;
  @override
  Map<String, dynamic> get meta {
    if (_meta is EqualUnmodifiableMapView) return _meta;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_meta);
  }

  @override
  final String timestamp;

  /// Create a copy of OTPResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OTPResponseCopyWith<_OTPResponse> get copyWith =>
      __$OTPResponseCopyWithImpl<_OTPResponse>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$OTPResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OTPResponse &&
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
    return 'OTPResponse(status: $status, statusCode: $statusCode, message: $message, data: $data, meta: $meta, timestamp: $timestamp)';
  }
}

/// @nodoc
abstract mixin class _$OTPResponseCopyWith<$Res>
    implements $OTPResponseCopyWith<$Res> {
  factory _$OTPResponseCopyWith(
          _OTPResponse value, $Res Function(_OTPResponse) _then) =
      __$OTPResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String status,
      int statusCode,
      String message,
      OTPResponseData data,
      Map<String, dynamic> meta,
      String timestamp});

  @override
  $OTPResponseDataCopyWith<$Res> get data;
}

/// @nodoc
class __$OTPResponseCopyWithImpl<$Res> implements _$OTPResponseCopyWith<$Res> {
  __$OTPResponseCopyWithImpl(this._self, this._then);

  final _OTPResponse _self;
  final $Res Function(_OTPResponse) _then;

  /// Create a copy of OTPResponse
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
    return _then(_OTPResponse(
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
              as OTPResponseData,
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

  /// Create a copy of OTPResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OTPResponseDataCopyWith<$Res> get data {
    return $OTPResponseDataCopyWith<$Res>(_self.data, (value) {
      return _then(_self.copyWith(data: value));
    });
  }
}

/// @nodoc
mixin _$OTPResponseData {
  OTPUser get user;

  /// Create a copy of OTPResponseData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OTPResponseDataCopyWith<OTPResponseData> get copyWith =>
      _$OTPResponseDataCopyWithImpl<OTPResponseData>(
          this as OTPResponseData, _$identity);

  /// Serializes this OTPResponseData to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OTPResponseData &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, user);

  @override
  String toString() {
    return 'OTPResponseData(user: $user)';
  }
}

/// @nodoc
abstract mixin class $OTPResponseDataCopyWith<$Res> {
  factory $OTPResponseDataCopyWith(
          OTPResponseData value, $Res Function(OTPResponseData) _then) =
      _$OTPResponseDataCopyWithImpl;
  @useResult
  $Res call({OTPUser user});

  $OTPUserCopyWith<$Res> get user;
}

/// @nodoc
class _$OTPResponseDataCopyWithImpl<$Res>
    implements $OTPResponseDataCopyWith<$Res> {
  _$OTPResponseDataCopyWithImpl(this._self, this._then);

  final OTPResponseData _self;
  final $Res Function(OTPResponseData) _then;

  /// Create a copy of OTPResponseData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = null,
  }) {
    return _then(_self.copyWith(
      user: null == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as OTPUser,
    ));
  }

  /// Create a copy of OTPResponseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OTPUserCopyWith<$Res> get user {
    return $OTPUserCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _OTPResponseData implements OTPResponseData {
  const _OTPResponseData({required this.user});
  factory _OTPResponseData.fromJson(Map<String, dynamic> json) =>
      _$OTPResponseDataFromJson(json);

  @override
  final OTPUser user;

  /// Create a copy of OTPResponseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OTPResponseDataCopyWith<_OTPResponseData> get copyWith =>
      __$OTPResponseDataCopyWithImpl<_OTPResponseData>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$OTPResponseDataToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OTPResponseData &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, user);

  @override
  String toString() {
    return 'OTPResponseData(user: $user)';
  }
}

/// @nodoc
abstract mixin class _$OTPResponseDataCopyWith<$Res>
    implements $OTPResponseDataCopyWith<$Res> {
  factory _$OTPResponseDataCopyWith(
          _OTPResponseData value, $Res Function(_OTPResponseData) _then) =
      __$OTPResponseDataCopyWithImpl;
  @override
  @useResult
  $Res call({OTPUser user});

  @override
  $OTPUserCopyWith<$Res> get user;
}

/// @nodoc
class __$OTPResponseDataCopyWithImpl<$Res>
    implements _$OTPResponseDataCopyWith<$Res> {
  __$OTPResponseDataCopyWithImpl(this._self, this._then);

  final _OTPResponseData _self;
  final $Res Function(_OTPResponseData) _then;

  /// Create a copy of OTPResponseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? user = null,
  }) {
    return _then(_OTPResponseData(
      user: null == user
          ? _self.user
          : user // ignore: cast_nullable_to_non_nullable
              as OTPUser,
    ));
  }

  /// Create a copy of OTPResponseData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OTPUserCopyWith<$Res> get user {
    return $OTPUserCopyWith<$Res>(_self.user, (value) {
      return _then(_self.copyWith(user: value));
    });
  }
}

/// @nodoc
mixin _$OTPUser {
  String get id;
  String get email;
  String get username;

  /// Create a copy of OTPUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OTPUserCopyWith<OTPUser> get copyWith =>
      _$OTPUserCopyWithImpl<OTPUser>(this as OTPUser, _$identity);

  /// Serializes this OTPUser to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OTPUser &&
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
    return 'OTPUser(id: $id, email: $email, username: $username)';
  }
}

/// @nodoc
abstract mixin class $OTPUserCopyWith<$Res> {
  factory $OTPUserCopyWith(OTPUser value, $Res Function(OTPUser) _then) =
      _$OTPUserCopyWithImpl;
  @useResult
  $Res call({String id, String email, String username});
}

/// @nodoc
class _$OTPUserCopyWithImpl<$Res> implements $OTPUserCopyWith<$Res> {
  _$OTPUserCopyWithImpl(this._self, this._then);

  final OTPUser _self;
  final $Res Function(OTPUser) _then;

  /// Create a copy of OTPUser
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
class _OTPUser implements OTPUser {
  const _OTPUser(
      {required this.id, required this.email, required this.username});
  factory _OTPUser.fromJson(Map<String, dynamic> json) =>
      _$OTPUserFromJson(json);

  @override
  final String id;
  @override
  final String email;
  @override
  final String username;

  /// Create a copy of OTPUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$OTPUserCopyWith<_OTPUser> get copyWith =>
      __$OTPUserCopyWithImpl<_OTPUser>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$OTPUserToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _OTPUser &&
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
    return 'OTPUser(id: $id, email: $email, username: $username)';
  }
}

/// @nodoc
abstract mixin class _$OTPUserCopyWith<$Res> implements $OTPUserCopyWith<$Res> {
  factory _$OTPUserCopyWith(_OTPUser value, $Res Function(_OTPUser) _then) =
      __$OTPUserCopyWithImpl;
  @override
  @useResult
  $Res call({String id, String email, String username});
}

/// @nodoc
class __$OTPUserCopyWithImpl<$Res> implements _$OTPUserCopyWith<$Res> {
  __$OTPUserCopyWithImpl(this._self, this._then);

  final _OTPUser _self;
  final $Res Function(_OTPUser) _then;

  /// Create a copy of OTPUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? email = null,
    Object? username = null,
  }) {
    return _then(_OTPUser(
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
