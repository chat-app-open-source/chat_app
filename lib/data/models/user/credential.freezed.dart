// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credential.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Credential {
  @HiveField(1)
  String get id;
  @HiveField(2)
  @Uint8ListConverter()
  Uint8List get publicKey;
  @HiveField(3)
  int get counter;
  @HiveField(4)
  List<String> get transports;
  @HiveField(5)
  String get deviceType;
  @HiveField(6)
  String get deviceName;
  @HiveField(7)
  String get webauthnUserID;
  @HiveField(8)
  String get deviceTypeInternal;
  @HiveField(9)
  bool get backedUp;
  @HiveField(10)
  @Iso8601DateTimeConverter()
  DateTime get createdAt;
  @HiveField(11)
  @NullableIso8601DateTimeConverter()
  DateTime? get lastUsed;

  /// Create a copy of Credential
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CredentialCopyWith<Credential> get copyWith =>
      _$CredentialCopyWithImpl<Credential>(this as Credential, _$identity);

  /// Serializes this Credential to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Credential &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.publicKey, publicKey) &&
            (identical(other.counter, counter) || other.counter == counter) &&
            const DeepCollectionEquality()
                .equals(other.transports, transports) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.webauthnUserID, webauthnUserID) ||
                other.webauthnUserID == webauthnUserID) &&
            (identical(other.deviceTypeInternal, deviceTypeInternal) ||
                other.deviceTypeInternal == deviceTypeInternal) &&
            (identical(other.backedUp, backedUp) ||
                other.backedUp == backedUp) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.lastUsed, lastUsed) ||
                other.lastUsed == lastUsed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      const DeepCollectionEquality().hash(publicKey),
      counter,
      const DeepCollectionEquality().hash(transports),
      deviceType,
      deviceName,
      webauthnUserID,
      deviceTypeInternal,
      backedUp,
      createdAt,
      lastUsed);

  @override
  String toString() {
    return 'Credential(id: $id, publicKey: $publicKey, counter: $counter, transports: $transports, deviceType: $deviceType, deviceName: $deviceName, webauthnUserID: $webauthnUserID, deviceTypeInternal: $deviceTypeInternal, backedUp: $backedUp, createdAt: $createdAt, lastUsed: $lastUsed)';
  }
}

/// @nodoc
abstract mixin class $CredentialCopyWith<$Res> {
  factory $CredentialCopyWith(
          Credential value, $Res Function(Credential) _then) =
      _$CredentialCopyWithImpl;
  @useResult
  $Res call(
      {@HiveField(1) String id,
      @HiveField(2) @Uint8ListConverter() Uint8List publicKey,
      @HiveField(3) int counter,
      @HiveField(4) List<String> transports,
      @HiveField(5) String deviceType,
      @HiveField(6) String deviceName,
      @HiveField(7) String webauthnUserID,
      @HiveField(8) String deviceTypeInternal,
      @HiveField(9) bool backedUp,
      @HiveField(10) @Iso8601DateTimeConverter() DateTime createdAt,
      @HiveField(11) @NullableIso8601DateTimeConverter() DateTime? lastUsed});
}

/// @nodoc
class _$CredentialCopyWithImpl<$Res> implements $CredentialCopyWith<$Res> {
  _$CredentialCopyWithImpl(this._self, this._then);

  final Credential _self;
  final $Res Function(Credential) _then;

  /// Create a copy of Credential
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? publicKey = null,
    Object? counter = null,
    Object? transports = null,
    Object? deviceType = null,
    Object? deviceName = null,
    Object? webauthnUserID = null,
    Object? deviceTypeInternal = null,
    Object? backedUp = null,
    Object? createdAt = null,
    Object? lastUsed = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      publicKey: null == publicKey
          ? _self.publicKey
          : publicKey // ignore: cast_nullable_to_non_nullable
              as Uint8List,
      counter: null == counter
          ? _self.counter
          : counter // ignore: cast_nullable_to_non_nullable
              as int,
      transports: null == transports
          ? _self.transports
          : transports // ignore: cast_nullable_to_non_nullable
              as List<String>,
      deviceType: null == deviceType
          ? _self.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _self.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      webauthnUserID: null == webauthnUserID
          ? _self.webauthnUserID
          : webauthnUserID // ignore: cast_nullable_to_non_nullable
              as String,
      deviceTypeInternal: null == deviceTypeInternal
          ? _self.deviceTypeInternal
          : deviceTypeInternal // ignore: cast_nullable_to_non_nullable
              as String,
      backedUp: null == backedUp
          ? _self.backedUp
          : backedUp // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastUsed: freezed == lastUsed
          ? _self.lastUsed
          : lastUsed // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
@HiveField(0)
class _Credential implements Credential {
  const _Credential(
      {@HiveField(1) required this.id,
      @HiveField(2) @Uint8ListConverter() required this.publicKey,
      @HiveField(3) this.counter = 0,
      @HiveField(4) final List<String> transports = const [],
      @HiveField(5) this.deviceType = 'android',
      @HiveField(6) this.deviceName = 'Unknown Device',
      @HiveField(7) required this.webauthnUserID,
      @HiveField(8) this.deviceTypeInternal = 'singleDevice',
      @HiveField(9) this.backedUp = false,
      @HiveField(10) @Iso8601DateTimeConverter() required this.createdAt,
      @HiveField(11) @NullableIso8601DateTimeConverter() this.lastUsed})
      : _transports = transports;
  factory _Credential.fromJson(Map<String, dynamic> json) =>
      _$CredentialFromJson(json);

  @override
  @HiveField(1)
  final String id;
  @override
  @HiveField(2)
  @Uint8ListConverter()
  final Uint8List publicKey;
  @override
  @JsonKey()
  @HiveField(3)
  final int counter;
  final List<String> _transports;
  @override
  @JsonKey()
  @HiveField(4)
  List<String> get transports {
    if (_transports is EqualUnmodifiableListView) return _transports;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_transports);
  }

  @override
  @JsonKey()
  @HiveField(5)
  final String deviceType;
  @override
  @JsonKey()
  @HiveField(6)
  final String deviceName;
  @override
  @HiveField(7)
  final String webauthnUserID;
  @override
  @JsonKey()
  @HiveField(8)
  final String deviceTypeInternal;
  @override
  @JsonKey()
  @HiveField(9)
  final bool backedUp;
  @override
  @HiveField(10)
  @Iso8601DateTimeConverter()
  final DateTime createdAt;
  @override
  @HiveField(11)
  @NullableIso8601DateTimeConverter()
  final DateTime? lastUsed;

  /// Create a copy of Credential
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CredentialCopyWith<_Credential> get copyWith =>
      __$CredentialCopyWithImpl<_Credential>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CredentialToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Credential &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other.publicKey, publicKey) &&
            (identical(other.counter, counter) || other.counter == counter) &&
            const DeepCollectionEquality()
                .equals(other._transports, _transports) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType) &&
            (identical(other.deviceName, deviceName) ||
                other.deviceName == deviceName) &&
            (identical(other.webauthnUserID, webauthnUserID) ||
                other.webauthnUserID == webauthnUserID) &&
            (identical(other.deviceTypeInternal, deviceTypeInternal) ||
                other.deviceTypeInternal == deviceTypeInternal) &&
            (identical(other.backedUp, backedUp) ||
                other.backedUp == backedUp) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.lastUsed, lastUsed) ||
                other.lastUsed == lastUsed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      const DeepCollectionEquality().hash(publicKey),
      counter,
      const DeepCollectionEquality().hash(_transports),
      deviceType,
      deviceName,
      webauthnUserID,
      deviceTypeInternal,
      backedUp,
      createdAt,
      lastUsed);

  @override
  String toString() {
    return 'Credential(id: $id, publicKey: $publicKey, counter: $counter, transports: $transports, deviceType: $deviceType, deviceName: $deviceName, webauthnUserID: $webauthnUserID, deviceTypeInternal: $deviceTypeInternal, backedUp: $backedUp, createdAt: $createdAt, lastUsed: $lastUsed)';
  }
}

/// @nodoc
abstract mixin class _$CredentialCopyWith<$Res>
    implements $CredentialCopyWith<$Res> {
  factory _$CredentialCopyWith(
          _Credential value, $Res Function(_Credential) _then) =
      __$CredentialCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@HiveField(1) String id,
      @HiveField(2) @Uint8ListConverter() Uint8List publicKey,
      @HiveField(3) int counter,
      @HiveField(4) List<String> transports,
      @HiveField(5) String deviceType,
      @HiveField(6) String deviceName,
      @HiveField(7) String webauthnUserID,
      @HiveField(8) String deviceTypeInternal,
      @HiveField(9) bool backedUp,
      @HiveField(10) @Iso8601DateTimeConverter() DateTime createdAt,
      @HiveField(11) @NullableIso8601DateTimeConverter() DateTime? lastUsed});
}

/// @nodoc
class __$CredentialCopyWithImpl<$Res> implements _$CredentialCopyWith<$Res> {
  __$CredentialCopyWithImpl(this._self, this._then);

  final _Credential _self;
  final $Res Function(_Credential) _then;

  /// Create a copy of Credential
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? publicKey = null,
    Object? counter = null,
    Object? transports = null,
    Object? deviceType = null,
    Object? deviceName = null,
    Object? webauthnUserID = null,
    Object? deviceTypeInternal = null,
    Object? backedUp = null,
    Object? createdAt = null,
    Object? lastUsed = freezed,
  }) {
    return _then(_Credential(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      publicKey: null == publicKey
          ? _self.publicKey
          : publicKey // ignore: cast_nullable_to_non_nullable
              as Uint8List,
      counter: null == counter
          ? _self.counter
          : counter // ignore: cast_nullable_to_non_nullable
              as int,
      transports: null == transports
          ? _self._transports
          : transports // ignore: cast_nullable_to_non_nullable
              as List<String>,
      deviceType: null == deviceType
          ? _self.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String,
      deviceName: null == deviceName
          ? _self.deviceName
          : deviceName // ignore: cast_nullable_to_non_nullable
              as String,
      webauthnUserID: null == webauthnUserID
          ? _self.webauthnUserID
          : webauthnUserID // ignore: cast_nullable_to_non_nullable
              as String,
      deviceTypeInternal: null == deviceTypeInternal
          ? _self.deviceTypeInternal
          : deviceTypeInternal // ignore: cast_nullable_to_non_nullable
              as String,
      backedUp: null == backedUp
          ? _self.backedUp
          : backedUp // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      lastUsed: freezed == lastUsed
          ? _self.lastUsed
          : lastUsed // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

// dart format on
