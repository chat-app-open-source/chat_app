// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SyncEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SyncEvent()';
  }
}

/// @nodoc
class $SyncEventCopyWith<$Res> {
  $SyncEventCopyWith(SyncEvent _, $Res Function(SyncEvent) __);
}

/// @nodoc

class SyncStarted implements SyncEvent {
  const SyncStarted();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SyncStarted);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SyncEvent.started()';
  }
}

/// @nodoc

class SyncCompleted implements SyncEvent {
  const SyncCompleted();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SyncCompleted);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SyncEvent.completed()';
  }
}

/// @nodoc

class SyncFailed implements SyncEvent {
  const SyncFailed(this.error);

  final String error;

  /// Create a copy of SyncEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncFailedCopyWith<SyncFailed> get copyWith =>
      _$SyncFailedCopyWithImpl<SyncFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncFailed &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  @override
  String toString() {
    return 'SyncEvent.failed(error: $error)';
  }
}

/// @nodoc
abstract mixin class $SyncFailedCopyWith<$Res>
    implements $SyncEventCopyWith<$Res> {
  factory $SyncFailedCopyWith(
          SyncFailed value, $Res Function(SyncFailed) _then) =
      _$SyncFailedCopyWithImpl;
  @useResult
  $Res call({String error});
}

/// @nodoc
class _$SyncFailedCopyWithImpl<$Res> implements $SyncFailedCopyWith<$Res> {
  _$SyncFailedCopyWithImpl(this._self, this._then);

  final SyncFailed _self;
  final $Res Function(SyncFailed) _then;

  /// Create a copy of SyncEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? error = null,
  }) {
    return _then(SyncFailed(
      null == error
          ? _self.error
          : error // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class SyncProgress implements SyncEvent {
  const SyncProgress(this.processed, this.total);

  final int processed;
  final int total;

  /// Create a copy of SyncEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncProgressCopyWith<SyncProgress> get copyWith =>
      _$SyncProgressCopyWithImpl<SyncProgress>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncProgress &&
            (identical(other.processed, processed) ||
                other.processed == processed) &&
            (identical(other.total, total) || other.total == total));
  }

  @override
  int get hashCode => Object.hash(runtimeType, processed, total);

  @override
  String toString() {
    return 'SyncEvent.progress(processed: $processed, total: $total)';
  }
}

/// @nodoc
abstract mixin class $SyncProgressCopyWith<$Res>
    implements $SyncEventCopyWith<$Res> {
  factory $SyncProgressCopyWith(
          SyncProgress value, $Res Function(SyncProgress) _then) =
      _$SyncProgressCopyWithImpl;
  @useResult
  $Res call({int processed, int total});
}

/// @nodoc
class _$SyncProgressCopyWithImpl<$Res> implements $SyncProgressCopyWith<$Res> {
  _$SyncProgressCopyWithImpl(this._self, this._then);

  final SyncProgress _self;
  final $Res Function(SyncProgress) _then;

  /// Create a copy of SyncEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? processed = null,
    Object? total = null,
  }) {
    return _then(SyncProgress(
      null == processed
          ? _self.processed
          : processed // ignore: cast_nullable_to_non_nullable
              as int,
      null == total
          ? _self.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$SyncStatus {
  bool get isSyncing;
  int get queueSize;
  DateTime? get lastSync;
  bool get hasPendingChanges;
  int get successfulSyncs;
  int get failedSyncs;

  /// Create a copy of SyncStatus
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SyncStatusCopyWith<SyncStatus> get copyWith =>
      _$SyncStatusCopyWithImpl<SyncStatus>(this as SyncStatus, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SyncStatus &&
            (identical(other.isSyncing, isSyncing) ||
                other.isSyncing == isSyncing) &&
            (identical(other.queueSize, queueSize) ||
                other.queueSize == queueSize) &&
            (identical(other.lastSync, lastSync) ||
                other.lastSync == lastSync) &&
            (identical(other.hasPendingChanges, hasPendingChanges) ||
                other.hasPendingChanges == hasPendingChanges) &&
            (identical(other.successfulSyncs, successfulSyncs) ||
                other.successfulSyncs == successfulSyncs) &&
            (identical(other.failedSyncs, failedSyncs) ||
                other.failedSyncs == failedSyncs));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isSyncing, queueSize, lastSync,
      hasPendingChanges, successfulSyncs, failedSyncs);

  @override
  String toString() {
    return 'SyncStatus(isSyncing: $isSyncing, queueSize: $queueSize, lastSync: $lastSync, hasPendingChanges: $hasPendingChanges, successfulSyncs: $successfulSyncs, failedSyncs: $failedSyncs)';
  }
}

/// @nodoc
abstract mixin class $SyncStatusCopyWith<$Res> {
  factory $SyncStatusCopyWith(
          SyncStatus value, $Res Function(SyncStatus) _then) =
      _$SyncStatusCopyWithImpl;
  @useResult
  $Res call(
      {bool isSyncing,
      int queueSize,
      DateTime? lastSync,
      bool hasPendingChanges,
      int successfulSyncs,
      int failedSyncs});
}

/// @nodoc
class _$SyncStatusCopyWithImpl<$Res> implements $SyncStatusCopyWith<$Res> {
  _$SyncStatusCopyWithImpl(this._self, this._then);

  final SyncStatus _self;
  final $Res Function(SyncStatus) _then;

  /// Create a copy of SyncStatus
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isSyncing = null,
    Object? queueSize = null,
    Object? lastSync = freezed,
    Object? hasPendingChanges = null,
    Object? successfulSyncs = null,
    Object? failedSyncs = null,
  }) {
    return _then(_self.copyWith(
      isSyncing: null == isSyncing
          ? _self.isSyncing
          : isSyncing // ignore: cast_nullable_to_non_nullable
              as bool,
      queueSize: null == queueSize
          ? _self.queueSize
          : queueSize // ignore: cast_nullable_to_non_nullable
              as int,
      lastSync: freezed == lastSync
          ? _self.lastSync
          : lastSync // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      hasPendingChanges: null == hasPendingChanges
          ? _self.hasPendingChanges
          : hasPendingChanges // ignore: cast_nullable_to_non_nullable
              as bool,
      successfulSyncs: null == successfulSyncs
          ? _self.successfulSyncs
          : successfulSyncs // ignore: cast_nullable_to_non_nullable
              as int,
      failedSyncs: null == failedSyncs
          ? _self.failedSyncs
          : failedSyncs // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _SyncStatus implements SyncStatus {
  const _SyncStatus(
      {required this.isSyncing,
      required this.queueSize,
      required this.lastSync,
      required this.hasPendingChanges,
      required this.successfulSyncs,
      required this.failedSyncs});

  @override
  final bool isSyncing;
  @override
  final int queueSize;
  @override
  final DateTime? lastSync;
  @override
  final bool hasPendingChanges;
  @override
  final int successfulSyncs;
  @override
  final int failedSyncs;

  /// Create a copy of SyncStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SyncStatusCopyWith<_SyncStatus> get copyWith =>
      __$SyncStatusCopyWithImpl<_SyncStatus>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SyncStatus &&
            (identical(other.isSyncing, isSyncing) ||
                other.isSyncing == isSyncing) &&
            (identical(other.queueSize, queueSize) ||
                other.queueSize == queueSize) &&
            (identical(other.lastSync, lastSync) ||
                other.lastSync == lastSync) &&
            (identical(other.hasPendingChanges, hasPendingChanges) ||
                other.hasPendingChanges == hasPendingChanges) &&
            (identical(other.successfulSyncs, successfulSyncs) ||
                other.successfulSyncs == successfulSyncs) &&
            (identical(other.failedSyncs, failedSyncs) ||
                other.failedSyncs == failedSyncs));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isSyncing, queueSize, lastSync,
      hasPendingChanges, successfulSyncs, failedSyncs);

  @override
  String toString() {
    return 'SyncStatus(isSyncing: $isSyncing, queueSize: $queueSize, lastSync: $lastSync, hasPendingChanges: $hasPendingChanges, successfulSyncs: $successfulSyncs, failedSyncs: $failedSyncs)';
  }
}

/// @nodoc
abstract mixin class _$SyncStatusCopyWith<$Res>
    implements $SyncStatusCopyWith<$Res> {
  factory _$SyncStatusCopyWith(
          _SyncStatus value, $Res Function(_SyncStatus) _then) =
      __$SyncStatusCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isSyncing,
      int queueSize,
      DateTime? lastSync,
      bool hasPendingChanges,
      int successfulSyncs,
      int failedSyncs});
}

/// @nodoc
class __$SyncStatusCopyWithImpl<$Res> implements _$SyncStatusCopyWith<$Res> {
  __$SyncStatusCopyWithImpl(this._self, this._then);

  final _SyncStatus _self;
  final $Res Function(_SyncStatus) _then;

  /// Create a copy of SyncStatus
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isSyncing = null,
    Object? queueSize = null,
    Object? lastSync = freezed,
    Object? hasPendingChanges = null,
    Object? successfulSyncs = null,
    Object? failedSyncs = null,
  }) {
    return _then(_SyncStatus(
      isSyncing: null == isSyncing
          ? _self.isSyncing
          : isSyncing // ignore: cast_nullable_to_non_nullable
              as bool,
      queueSize: null == queueSize
          ? _self.queueSize
          : queueSize // ignore: cast_nullable_to_non_nullable
              as int,
      lastSync: freezed == lastSync
          ? _self.lastSync
          : lastSync // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      hasPendingChanges: null == hasPendingChanges
          ? _self.hasPendingChanges
          : hasPendingChanges // ignore: cast_nullable_to_non_nullable
              as bool,
      successfulSyncs: null == successfulSyncs
          ? _self.successfulSyncs
          : successfulSyncs // ignore: cast_nullable_to_non_nullable
              as int,
      failedSyncs: null == failedSyncs
          ? _self.failedSyncs
          : failedSyncs // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
