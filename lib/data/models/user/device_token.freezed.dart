// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_token.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeviceToken {
  @HiveField(1)
  String get token;
  @HiveField(2)
  String get platform;
  @HiveField(3)
  @Iso8601DateTimeConverter()
  DateTime get createdAt;

  /// Create a copy of DeviceToken
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeviceTokenCopyWith<DeviceToken> get copyWith =>
      _$DeviceTokenCopyWithImpl<DeviceToken>(this as DeviceToken, _$identity);

  /// Serializes this DeviceToken to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeviceToken &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.platform, platform) ||
                other.platform == platform) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, token, platform, createdAt);

  @override
  String toString() {
    return 'DeviceToken(token: $token, platform: $platform, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $DeviceTokenCopyWith<$Res> {
  factory $DeviceTokenCopyWith(
          DeviceToken value, $Res Function(DeviceToken) _then) =
      _$DeviceTokenCopyWithImpl;
  @useResult
  $Res call(
      {@HiveField(1) String token,
      @HiveField(2) String platform,
      @HiveField(3) @Iso8601DateTimeConverter() DateTime createdAt});
}

/// @nodoc
class _$DeviceTokenCopyWithImpl<$Res> implements $DeviceTokenCopyWith<$Res> {
  _$DeviceTokenCopyWithImpl(this._self, this._then);

  final DeviceToken _self;
  final $Res Function(DeviceToken) _then;

  /// Create a copy of DeviceToken
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
    Object? platform = null,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      token: null == token
          ? _self.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      platform: null == platform
          ? _self.platform
          : platform // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveField(0)
class _DeviceToken implements DeviceToken {
  const _DeviceToken(
      {@HiveField(1) required this.token,
      @HiveField(2) required this.platform,
      @HiveField(3) @Iso8601DateTimeConverter() required this.createdAt});
  factory _DeviceToken.fromJson(Map<String, dynamic> json) =>
      _$DeviceTokenFromJson(json);

  @override
  @HiveField(1)
  final String token;
  @override
  @HiveField(2)
  final String platform;
  @override
  @HiveField(3)
  @Iso8601DateTimeConverter()
  final DateTime createdAt;

  /// Create a copy of DeviceToken
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeviceTokenCopyWith<_DeviceToken> get copyWith =>
      __$DeviceTokenCopyWithImpl<_DeviceToken>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DeviceTokenToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _DeviceToken &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.platform, platform) ||
                other.platform == platform) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, token, platform, createdAt);

  @override
  String toString() {
    return 'DeviceToken(token: $token, platform: $platform, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$DeviceTokenCopyWith<$Res>
    implements $DeviceTokenCopyWith<$Res> {
  factory _$DeviceTokenCopyWith(
          _DeviceToken value, $Res Function(_DeviceToken) _then) =
      __$DeviceTokenCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@HiveField(1) String token,
      @HiveField(2) String platform,
      @HiveField(3) @Iso8601DateTimeConverter() DateTime createdAt});
}

/// @nodoc
class __$DeviceTokenCopyWithImpl<$Res> implements _$DeviceTokenCopyWith<$Res> {
  __$DeviceTokenCopyWithImpl(this._self, this._then);

  final _DeviceToken _self;
  final $Res Function(_DeviceToken) _then;

  /// Create a copy of DeviceToken
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? token = null,
    Object? platform = null,
    Object? createdAt = null,
  }) {
    return _then(_DeviceToken(
      token: null == token
          ? _self.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
      platform: null == platform
          ? _self.platform
          : platform // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
