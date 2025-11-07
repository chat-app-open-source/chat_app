// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'encryption_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EncryptionSettings {
  @HiveField(1)
  String get algorithm;
  @HiveField(2)
  int get keyRotationInterval;
  @HiveField(3)
  @Iso8601DateTimeConverter()
  DateTime get lastKeyRotation;

  /// Create a copy of EncryptionSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EncryptionSettingsCopyWith<EncryptionSettings> get copyWith =>
      _$EncryptionSettingsCopyWithImpl<EncryptionSettings>(
          this as EncryptionSettings, _$identity);

  /// Serializes this EncryptionSettings to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EncryptionSettings &&
            (identical(other.algorithm, algorithm) ||
                other.algorithm == algorithm) &&
            (identical(other.keyRotationInterval, keyRotationInterval) ||
                other.keyRotationInterval == keyRotationInterval) &&
            (identical(other.lastKeyRotation, lastKeyRotation) ||
                other.lastKeyRotation == lastKeyRotation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, algorithm, keyRotationInterval, lastKeyRotation);

  @override
  String toString() {
    return 'EncryptionSettings(algorithm: $algorithm, keyRotationInterval: $keyRotationInterval, lastKeyRotation: $lastKeyRotation)';
  }
}

/// @nodoc
abstract mixin class $EncryptionSettingsCopyWith<$Res> {
  factory $EncryptionSettingsCopyWith(
          EncryptionSettings value, $Res Function(EncryptionSettings) _then) =
      _$EncryptionSettingsCopyWithImpl;
  @useResult
  $Res call(
      {@HiveField(1) String algorithm,
      @HiveField(2) int keyRotationInterval,
      @HiveField(3) @Iso8601DateTimeConverter() DateTime lastKeyRotation});
}

/// @nodoc
class _$EncryptionSettingsCopyWithImpl<$Res>
    implements $EncryptionSettingsCopyWith<$Res> {
  _$EncryptionSettingsCopyWithImpl(this._self, this._then);

  final EncryptionSettings _self;
  final $Res Function(EncryptionSettings) _then;

  /// Create a copy of EncryptionSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? algorithm = null,
    Object? keyRotationInterval = null,
    Object? lastKeyRotation = null,
  }) {
    return _then(_self.copyWith(
      algorithm: null == algorithm
          ? _self.algorithm
          : algorithm // ignore: cast_nullable_to_non_nullable
              as String,
      keyRotationInterval: null == keyRotationInterval
          ? _self.keyRotationInterval
          : keyRotationInterval // ignore: cast_nullable_to_non_nullable
              as int,
      lastKeyRotation: null == lastKeyRotation
          ? _self.lastKeyRotation
          : lastKeyRotation // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveField(0)
class _EncryptionSettings implements EncryptionSettings {
  _EncryptionSettings(
      {@HiveField(1) this.algorithm = 'x25519-xsalsa20-poly1305',
      @HiveField(2) this.keyRotationInterval = 2592000000,
      @HiveField(3) @Iso8601DateTimeConverter() required this.lastKeyRotation});
  factory _EncryptionSettings.fromJson(Map<String, dynamic> json) =>
      _$EncryptionSettingsFromJson(json);

  @override
  @JsonKey()
  @HiveField(1)
  final String algorithm;
  @override
  @JsonKey()
  @HiveField(2)
  final int keyRotationInterval;
  @override
  @HiveField(3)
  @Iso8601DateTimeConverter()
  final DateTime lastKeyRotation;

  /// Create a copy of EncryptionSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$EncryptionSettingsCopyWith<_EncryptionSettings> get copyWith =>
      __$EncryptionSettingsCopyWithImpl<_EncryptionSettings>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$EncryptionSettingsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _EncryptionSettings &&
            (identical(other.algorithm, algorithm) ||
                other.algorithm == algorithm) &&
            (identical(other.keyRotationInterval, keyRotationInterval) ||
                other.keyRotationInterval == keyRotationInterval) &&
            (identical(other.lastKeyRotation, lastKeyRotation) ||
                other.lastKeyRotation == lastKeyRotation));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, algorithm, keyRotationInterval, lastKeyRotation);

  @override
  String toString() {
    return 'EncryptionSettings(algorithm: $algorithm, keyRotationInterval: $keyRotationInterval, lastKeyRotation: $lastKeyRotation)';
  }
}

/// @nodoc
abstract mixin class _$EncryptionSettingsCopyWith<$Res>
    implements $EncryptionSettingsCopyWith<$Res> {
  factory _$EncryptionSettingsCopyWith(
          _EncryptionSettings value, $Res Function(_EncryptionSettings) _then) =
      __$EncryptionSettingsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@HiveField(1) String algorithm,
      @HiveField(2) int keyRotationInterval,
      @HiveField(3) @Iso8601DateTimeConverter() DateTime lastKeyRotation});
}

/// @nodoc
class __$EncryptionSettingsCopyWithImpl<$Res>
    implements _$EncryptionSettingsCopyWith<$Res> {
  __$EncryptionSettingsCopyWithImpl(this._self, this._then);

  final _EncryptionSettings _self;
  final $Res Function(_EncryptionSettings) _then;

  /// Create a copy of EncryptionSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? algorithm = null,
    Object? keyRotationInterval = null,
    Object? lastKeyRotation = null,
  }) {
    return _then(_EncryptionSettings(
      algorithm: null == algorithm
          ? _self.algorithm
          : algorithm // ignore: cast_nullable_to_non_nullable
              as String,
      keyRotationInterval: null == keyRotationInterval
          ? _self.keyRotationInterval
          : keyRotationInterval // ignore: cast_nullable_to_non_nullable
              as int,
      lastKeyRotation: null == lastKeyRotation
          ? _self.lastKeyRotation
          : lastKeyRotation // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
