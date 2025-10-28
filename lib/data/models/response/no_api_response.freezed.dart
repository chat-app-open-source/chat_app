// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'no_api_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoApiResponse {
  @HiveField(1)
  bool get isConnected;
  @HiveField(2)
  String get message;
  @HiveField(3)
  DateTime? get timestamp;

  /// Create a copy of NoApiResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $NoApiResponseCopyWith<NoApiResponse> get copyWith =>
      _$NoApiResponseCopyWithImpl<NoApiResponse>(
          this as NoApiResponse, _$identity);

  /// Serializes this NoApiResponse to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is NoApiResponse &&
            (identical(other.isConnected, isConnected) ||
                other.isConnected == isConnected) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isConnected, message, timestamp);

  @override
  String toString() {
    return 'NoApiResponse(isConnected: $isConnected, message: $message, timestamp: $timestamp)';
  }
}

/// @nodoc
abstract mixin class $NoApiResponseCopyWith<$Res> {
  factory $NoApiResponseCopyWith(
          NoApiResponse value, $Res Function(NoApiResponse) _then) =
      _$NoApiResponseCopyWithImpl;
  @useResult
  $Res call(
      {@HiveField(1) bool isConnected,
      @HiveField(2) String message,
      @HiveField(3) DateTime? timestamp});
}

/// @nodoc
class _$NoApiResponseCopyWithImpl<$Res>
    implements $NoApiResponseCopyWith<$Res> {
  _$NoApiResponseCopyWithImpl(this._self, this._then);

  final NoApiResponse _self;
  final $Res Function(NoApiResponse) _then;

  /// Create a copy of NoApiResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isConnected = null,
    Object? message = null,
    Object? timestamp = freezed,
  }) {
    return _then(_self.copyWith(
      isConnected: null == isConnected
          ? _self.isConnected
          : isConnected // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: freezed == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveField(0)
class _NoApiResponse implements NoApiResponse {
  _NoApiResponse(
      {@HiveField(1) this.isConnected = false,
      @HiveField(2) this.message = 'No internet connection',
      @HiveField(3) this.timestamp = null});
  factory _NoApiResponse.fromJson(Map<String, dynamic> json) =>
      _$NoApiResponseFromJson(json);

  @override
  @JsonKey()
  @HiveField(1)
  final bool isConnected;
  @override
  @JsonKey()
  @HiveField(2)
  final String message;
  @override
  @JsonKey()
  @HiveField(3)
  final DateTime? timestamp;

  /// Create a copy of NoApiResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$NoApiResponseCopyWith<_NoApiResponse> get copyWith =>
      __$NoApiResponseCopyWithImpl<_NoApiResponse>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$NoApiResponseToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _NoApiResponse &&
            (identical(other.isConnected, isConnected) ||
                other.isConnected == isConnected) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isConnected, message, timestamp);

  @override
  String toString() {
    return 'NoApiResponse(isConnected: $isConnected, message: $message, timestamp: $timestamp)';
  }
}

/// @nodoc
abstract mixin class _$NoApiResponseCopyWith<$Res>
    implements $NoApiResponseCopyWith<$Res> {
  factory _$NoApiResponseCopyWith(
          _NoApiResponse value, $Res Function(_NoApiResponse) _then) =
      __$NoApiResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@HiveField(1) bool isConnected,
      @HiveField(2) String message,
      @HiveField(3) DateTime? timestamp});
}

/// @nodoc
class __$NoApiResponseCopyWithImpl<$Res>
    implements _$NoApiResponseCopyWith<$Res> {
  __$NoApiResponseCopyWithImpl(this._self, this._then);

  final _NoApiResponse _self;
  final $Res Function(_NoApiResponse) _then;

  /// Create a copy of NoApiResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isConnected = null,
    Object? message = null,
    Object? timestamp = freezed,
  }) {
    return _then(_NoApiResponse(
      isConnected: null == isConnected
          ? _self.isConnected
          : isConnected // ignore: cast_nullable_to_non_nullable
              as bool,
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      timestamp: freezed == timestamp
          ? _self.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
