// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'success_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SuccessResponse<T> {
  int get statusCode;
  String get message;
  T? get data;
  Map<String, dynamic>? get meta;

  /// Create a copy of SuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SuccessResponseCopyWith<T, SuccessResponse<T>> get copyWith =>
      _$SuccessResponseCopyWithImpl<T, SuccessResponse<T>>(
          this as SuccessResponse<T>, _$identity);

  /// Serializes this SuccessResponse to a JSON map.
  Map<String, dynamic> toJson(Object? Function(T) toJsonT);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SuccessResponse<T> &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other.data, data) &&
            const DeepCollectionEquality().equals(other.meta, meta));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      statusCode,
      message,
      const DeepCollectionEquality().hash(data),
      const DeepCollectionEquality().hash(meta));

  @override
  String toString() {
    return 'SuccessResponse<$T>(statusCode: $statusCode, message: $message, data: $data, meta: $meta)';
  }
}

/// @nodoc
abstract mixin class $SuccessResponseCopyWith<T, $Res> {
  factory $SuccessResponseCopyWith(
          SuccessResponse<T> value, $Res Function(SuccessResponse<T>) _then) =
      _$SuccessResponseCopyWithImpl;
  @useResult
  $Res call(
      {int statusCode, String message, T? data, Map<String, dynamic>? meta});
}

/// @nodoc
class _$SuccessResponseCopyWithImpl<T, $Res>
    implements $SuccessResponseCopyWith<T, $Res> {
  _$SuccessResponseCopyWithImpl(this._self, this._then);

  final SuccessResponse<T> _self;
  final $Res Function(SuccessResponse<T>) _then;

  /// Create a copy of SuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? statusCode = null,
    Object? message = null,
    Object? data = freezed,
    Object? meta = freezed,
  }) {
    return _then(_self.copyWith(
      statusCode: null == statusCode
          ? _self.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as T?,
      meta: freezed == meta
          ? _self.meta
          : meta // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)
class _SuccessResponse<T> implements SuccessResponse<T> {
  const _SuccessResponse(
      {required this.statusCode,
      required this.message,
      this.data,
      final Map<String, dynamic>? meta})
      : _meta = meta;
  factory _SuccessResponse.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$SuccessResponseFromJson(json, fromJsonT);

  @override
  final int statusCode;
  @override
  final String message;
  @override
  final T? data;
  final Map<String, dynamic>? _meta;
  @override
  Map<String, dynamic>? get meta {
    final value = _meta;
    if (value == null) return null;
    if (_meta is EqualUnmodifiableMapView) return _meta;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  /// Create a copy of SuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SuccessResponseCopyWith<T, _SuccessResponse<T>> get copyWith =>
      __$SuccessResponseCopyWithImpl<T, _SuccessResponse<T>>(this, _$identity);

  @override
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$SuccessResponseToJson<T>(this, toJsonT);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SuccessResponse<T> &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other.data, data) &&
            const DeepCollectionEquality().equals(other._meta, _meta));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      statusCode,
      message,
      const DeepCollectionEquality().hash(data),
      const DeepCollectionEquality().hash(_meta));

  @override
  String toString() {
    return 'SuccessResponse<$T>(statusCode: $statusCode, message: $message, data: $data, meta: $meta)';
  }
}

/// @nodoc
abstract mixin class _$SuccessResponseCopyWith<T, $Res>
    implements $SuccessResponseCopyWith<T, $Res> {
  factory _$SuccessResponseCopyWith(
          _SuccessResponse<T> value, $Res Function(_SuccessResponse<T>) _then) =
      __$SuccessResponseCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int statusCode, String message, T? data, Map<String, dynamic>? meta});
}

/// @nodoc
class __$SuccessResponseCopyWithImpl<T, $Res>
    implements _$SuccessResponseCopyWith<T, $Res> {
  __$SuccessResponseCopyWithImpl(this._self, this._then);

  final _SuccessResponse<T> _self;
  final $Res Function(_SuccessResponse<T>) _then;

  /// Create a copy of SuccessResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? statusCode = null,
    Object? message = null,
    Object? data = freezed,
    Object? meta = freezed,
  }) {
    return _then(_SuccessResponse<T>(
      statusCode: null == statusCode
          ? _self.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      data: freezed == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as T?,
      meta: freezed == meta
          ? _self._meta
          : meta // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

// dart format on
