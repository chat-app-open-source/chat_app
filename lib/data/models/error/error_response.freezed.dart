// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$APIErrorResponse {
  String get status;
  int get statusCode;
  String get message;
  dynamic get details;
  Map<String, dynamic> get meta;
  String get timestamp;

  /// Create a copy of APIErrorResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $APIErrorResponseCopyWith<APIErrorResponse> get copyWith =>
      _$APIErrorResponseCopyWithImpl<APIErrorResponse>(
          this as APIErrorResponse, _$identity);

  /// Serializes this APIErrorResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is APIErrorResponse &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other.details, details) &&
            const DeepCollectionEquality().equals(other.meta, meta) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      statusCode,
      message,
      const DeepCollectionEquality().hash(details),
      const DeepCollectionEquality().hash(meta),
      timestamp);

  @override
  String toString() {
    return 'APIErrorResponse(status: $status, statusCode: $statusCode, message: $message, details: $details, meta: $meta, timestamp: $timestamp)';
  }
}

/// @nodoc
abstract mixin class $APIErrorResponseCopyWith<$Res> {
  factory $APIErrorResponseCopyWith(
          APIErrorResponse value, $Res Function(APIErrorResponse) _then) =
      _$APIErrorResponseCopyWithImpl;
  @useResult
  $Res call(
      {String status,
      int statusCode,
      String message,
      dynamic details,
      Map<String, dynamic> meta,
      String timestamp});
}

/// @nodoc
class _$APIErrorResponseCopyWithImpl<$Res>
    implements $APIErrorResponseCopyWith<$Res> {
  _$APIErrorResponseCopyWithImpl(this._self, this._then);

  final APIErrorResponse _self;
  final $Res Function(APIErrorResponse) _then;

  /// Create a copy of APIErrorResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? statusCode = null,
    Object? message = null,
    Object? details = freezed,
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
      details: freezed == details
          ? _self.details
          : details // ignore: cast_nullable_to_non_nullable
              as dynamic,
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
}

/// @nodoc
@JsonSerializable()
class _APIErrorResponse implements APIErrorResponse {
  const _APIErrorResponse(
      {required this.status,
      required this.statusCode,
      required this.message,
      this.details,
      required final Map<String, dynamic> meta,
      required this.timestamp})
      : _meta = meta;
  factory _APIErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$APIErrorResponseFromJson(json);

  @override
  final String status;
  @override
  final int statusCode;
  @override
  final String message;
  @override
  final dynamic details;
  final Map<String, dynamic> _meta;
  @override
  Map<String, dynamic> get meta {
    if (_meta is EqualUnmodifiableMapView) return _meta;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_meta);
  }

  @override
  final String timestamp;

  /// Create a copy of APIErrorResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$APIErrorResponseCopyWith<_APIErrorResponse> get copyWith =>
      __$APIErrorResponseCopyWithImpl<_APIErrorResponse>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$APIErrorResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _APIErrorResponse &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other.details, details) &&
            const DeepCollectionEquality().equals(other._meta, _meta) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      statusCode,
      message,
      const DeepCollectionEquality().hash(details),
      const DeepCollectionEquality().hash(_meta),
      timestamp);

  @override
  String toString() {
    return 'APIErrorResponse(status: $status, statusCode: $statusCode, message: $message, details: $details, meta: $meta, timestamp: $timestamp)';
  }
}

/// @nodoc
abstract mixin class _$APIErrorResponseCopyWith<$Res>
    implements $APIErrorResponseCopyWith<$Res> {
  factory _$APIErrorResponseCopyWith(
          _APIErrorResponse value, $Res Function(_APIErrorResponse) _then) =
      __$APIErrorResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String status,
      int statusCode,
      String message,
      dynamic details,
      Map<String, dynamic> meta,
      String timestamp});
}

/// @nodoc
class __$APIErrorResponseCopyWithImpl<$Res>
    implements _$APIErrorResponseCopyWith<$Res> {
  __$APIErrorResponseCopyWithImpl(this._self, this._then);

  final _APIErrorResponse _self;
  final $Res Function(_APIErrorResponse) _then;

  /// Create a copy of APIErrorResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? statusCode = null,
    Object? message = null,
    Object? details = freezed,
    Object? meta = null,
    Object? timestamp = null,
  }) {
    return _then(_APIErrorResponse(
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
      details: freezed == details
          ? _self.details
          : details // ignore: cast_nullable_to_non_nullable
              as dynamic,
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
}

/// @nodoc
mixin _$NetworkError {
  String get message;
  int get statusCode;
  bool get isInternetError;

  /// Create a copy of NetworkError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NetworkErrorCopyWith<NetworkError> get copyWith =>
      _$NetworkErrorCopyWithImpl<NetworkError>(
          this as NetworkError, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NetworkError &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.isInternetError, isInternetError) ||
                other.isInternetError == isInternetError));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, message, statusCode, isInternetError);

  @override
  String toString() {
    return 'NetworkError(message: $message, statusCode: $statusCode, isInternetError: $isInternetError)';
  }
}

/// @nodoc
abstract mixin class $NetworkErrorCopyWith<$Res> {
  factory $NetworkErrorCopyWith(
          NetworkError value, $Res Function(NetworkError) _then) =
      _$NetworkErrorCopyWithImpl;
  @useResult
  $Res call({String message, int statusCode, bool isInternetError});
}

/// @nodoc
class _$NetworkErrorCopyWithImpl<$Res> implements $NetworkErrorCopyWith<$Res> {
  _$NetworkErrorCopyWithImpl(this._self, this._then);

  final NetworkError _self;
  final $Res Function(NetworkError) _then;

  /// Create a copy of NetworkError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? statusCode = null,
    Object? isInternetError = null,
  }) {
    return _then(_self.copyWith(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _self.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
      isInternetError: null == isInternetError
          ? _self.isInternetError
          : isInternetError // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _NetworkError implements NetworkError {
  const _NetworkError(
      {required this.message,
      required this.statusCode,
      this.isInternetError = false});

  @override
  final String message;
  @override
  final int statusCode;
  @override
  @JsonKey()
  final bool isInternetError;

  /// Create a copy of NetworkError
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NetworkErrorCopyWith<_NetworkError> get copyWith =>
      __$NetworkErrorCopyWithImpl<_NetworkError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NetworkError &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.isInternetError, isInternetError) ||
                other.isInternetError == isInternetError));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, message, statusCode, isInternetError);

  @override
  String toString() {
    return 'NetworkError(message: $message, statusCode: $statusCode, isInternetError: $isInternetError)';
  }
}

/// @nodoc
abstract mixin class _$NetworkErrorCopyWith<$Res>
    implements $NetworkErrorCopyWith<$Res> {
  factory _$NetworkErrorCopyWith(
          _NetworkError value, $Res Function(_NetworkError) _then) =
      __$NetworkErrorCopyWithImpl;
  @override
  @useResult
  $Res call({String message, int statusCode, bool isInternetError});
}

/// @nodoc
class __$NetworkErrorCopyWithImpl<$Res>
    implements _$NetworkErrorCopyWith<$Res> {
  __$NetworkErrorCopyWithImpl(this._self, this._then);

  final _NetworkError _self;
  final $Res Function(_NetworkError) _then;

  /// Create a copy of NetworkError
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
    Object? statusCode = null,
    Object? isInternetError = null,
  }) {
    return _then(_NetworkError(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      statusCode: null == statusCode
          ? _self.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
      isInternetError: null == isInternetError
          ? _self.isInternetError
          : isInternetError // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
