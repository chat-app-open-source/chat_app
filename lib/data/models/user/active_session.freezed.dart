// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActiveSession {
  @HiveField(1)
  String get sessionId;
  @HiveField(2)
  String get deviceType;
  @HiveField(3)
  String get userAgent;
  @HiveField(4)
  String get ipAddress;
  @HiveField(5)
  @Iso8601DateTimeConverter()
  DateTime get lastActivity;
  @HiveField(6)
  @Iso8601DateTimeConverter()
  DateTime get createdAt;

  /// Create a copy of ActiveSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActiveSessionCopyWith<ActiveSession> get copyWith =>
      _$ActiveSessionCopyWithImpl<ActiveSession>(
          this as ActiveSession, _$identity);

  /// Serializes this ActiveSession to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActiveSession &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType) &&
            (identical(other.userAgent, userAgent) ||
                other.userAgent == userAgent) &&
            (identical(other.ipAddress, ipAddress) ||
                other.ipAddress == ipAddress) &&
            (identical(other.lastActivity, lastActivity) ||
                other.lastActivity == lastActivity) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, sessionId, deviceType, userAgent,
      ipAddress, lastActivity, createdAt);

  @override
  String toString() {
    return 'ActiveSession(sessionId: $sessionId, deviceType: $deviceType, userAgent: $userAgent, ipAddress: $ipAddress, lastActivity: $lastActivity, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class $ActiveSessionCopyWith<$Res> {
  factory $ActiveSessionCopyWith(
          ActiveSession value, $Res Function(ActiveSession) _then) =
      _$ActiveSessionCopyWithImpl;
  @useResult
  $Res call(
      {@HiveField(1) String sessionId,
      @HiveField(2) String deviceType,
      @HiveField(3) String userAgent,
      @HiveField(4) String ipAddress,
      @HiveField(5) @Iso8601DateTimeConverter() DateTime lastActivity,
      @HiveField(6) @Iso8601DateTimeConverter() DateTime createdAt});
}

/// @nodoc
class _$ActiveSessionCopyWithImpl<$Res>
    implements $ActiveSessionCopyWith<$Res> {
  _$ActiveSessionCopyWithImpl(this._self, this._then);

  final ActiveSession _self;
  final $Res Function(ActiveSession) _then;

  /// Create a copy of ActiveSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? deviceType = null,
    Object? userAgent = null,
    Object? ipAddress = null,
    Object? lastActivity = null,
    Object? createdAt = null,
  }) {
    return _then(_self.copyWith(
      sessionId: null == sessionId
          ? _self.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String,
      deviceType: null == deviceType
          ? _self.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String,
      userAgent: null == userAgent
          ? _self.userAgent
          : userAgent // ignore: cast_nullable_to_non_nullable
              as String,
      ipAddress: null == ipAddress
          ? _self.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String,
      lastActivity: null == lastActivity
          ? _self.lastActivity
          : lastActivity // ignore: cast_nullable_to_non_nullable
              as DateTime,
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
class _ActiveSession implements ActiveSession {
  const _ActiveSession(
      {@HiveField(1) required this.sessionId,
      @HiveField(2) required this.deviceType,
      @HiveField(3) required this.userAgent,
      @HiveField(4) required this.ipAddress,
      @HiveField(5) @Iso8601DateTimeConverter() required this.lastActivity,
      @HiveField(6) @Iso8601DateTimeConverter() required this.createdAt});
  factory _ActiveSession.fromJson(Map<String, dynamic> json) =>
      _$ActiveSessionFromJson(json);

  @override
  @HiveField(1)
  final String sessionId;
  @override
  @HiveField(2)
  final String deviceType;
  @override
  @HiveField(3)
  final String userAgent;
  @override
  @HiveField(4)
  final String ipAddress;
  @override
  @HiveField(5)
  @Iso8601DateTimeConverter()
  final DateTime lastActivity;
  @override
  @HiveField(6)
  @Iso8601DateTimeConverter()
  final DateTime createdAt;

  /// Create a copy of ActiveSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ActiveSessionCopyWith<_ActiveSession> get copyWith =>
      __$ActiveSessionCopyWithImpl<_ActiveSession>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ActiveSessionToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ActiveSession &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType) &&
            (identical(other.userAgent, userAgent) ||
                other.userAgent == userAgent) &&
            (identical(other.ipAddress, ipAddress) ||
                other.ipAddress == ipAddress) &&
            (identical(other.lastActivity, lastActivity) ||
                other.lastActivity == lastActivity) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, sessionId, deviceType, userAgent,
      ipAddress, lastActivity, createdAt);

  @override
  String toString() {
    return 'ActiveSession(sessionId: $sessionId, deviceType: $deviceType, userAgent: $userAgent, ipAddress: $ipAddress, lastActivity: $lastActivity, createdAt: $createdAt)';
  }
}

/// @nodoc
abstract mixin class _$ActiveSessionCopyWith<$Res>
    implements $ActiveSessionCopyWith<$Res> {
  factory _$ActiveSessionCopyWith(
          _ActiveSession value, $Res Function(_ActiveSession) _then) =
      __$ActiveSessionCopyWithImpl;
  @override
  @useResult
  $Res call(
      {@HiveField(1) String sessionId,
      @HiveField(2) String deviceType,
      @HiveField(3) String userAgent,
      @HiveField(4) String ipAddress,
      @HiveField(5) @Iso8601DateTimeConverter() DateTime lastActivity,
      @HiveField(6) @Iso8601DateTimeConverter() DateTime createdAt});
}

/// @nodoc
class __$ActiveSessionCopyWithImpl<$Res>
    implements _$ActiveSessionCopyWith<$Res> {
  __$ActiveSessionCopyWithImpl(this._self, this._then);

  final _ActiveSession _self;
  final $Res Function(_ActiveSession) _then;

  /// Create a copy of ActiveSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? sessionId = null,
    Object? deviceType = null,
    Object? userAgent = null,
    Object? ipAddress = null,
    Object? lastActivity = null,
    Object? createdAt = null,
  }) {
    return _then(_ActiveSession(
      sessionId: null == sessionId
          ? _self.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String,
      deviceType: null == deviceType
          ? _self.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String,
      userAgent: null == userAgent
          ? _self.userAgent
          : userAgent // ignore: cast_nullable_to_non_nullable
              as String,
      ipAddress: null == ipAddress
          ? _self.ipAddress
          : ipAddress // ignore: cast_nullable_to_non_nullable
              as String,
      lastActivity: null == lastActivity
          ? _self.lastActivity
          : lastActivity // ignore: cast_nullable_to_non_nullable
              as DateTime,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
