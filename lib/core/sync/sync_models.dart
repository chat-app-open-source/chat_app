import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_models.freezed.dart';

@freezed
class SyncEvent with _$SyncEvent {
  const factory SyncEvent.started() = SyncStarted;
  const factory SyncEvent.completed() = SyncCompleted;
  const factory SyncEvent.failed(String error) = SyncFailed;
  const factory SyncEvent.progress(int processed, int total) = SyncProgress;
}

@freezed
abstract class SyncStatus with _$SyncStatus {
  const factory SyncStatus({
    required bool isSyncing,
    required int queueSize,
    required DateTime? lastSync,
    required bool hasPendingChanges,
    required int successfulSyncs,
    required int failedSyncs,
  }) = _SyncStatus;

  factory SyncStatus.initial() => const SyncStatus(
        isSyncing: false,
        queueSize: 0,
        lastSync: null,
        hasPendingChanges: false,
        successfulSyncs: 0,
        failedSyncs: 0,
      );
}

class SyncOperation {
  final String type;
  final String endpoint;
  final String method;
  final Map<String, dynamic> data;
  final DateTime timestamp;
  final int retryCount;

  SyncOperation({
    required this.type,
    required this.endpoint,
    required this.method,
    required this.data,
    DateTime? timestamp,
    this.retryCount = 0,
  }) : timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'endpoint': endpoint,
      'method': method,
      'data': data,
      'timestamp': timestamp.toIso8601String(),
      'retryCount': retryCount,
    };
  }

  factory SyncOperation.fromJson(Map<String, dynamic> json) {
    return SyncOperation(
      type: json['type'],
      endpoint: json['endpoint'],
      method: json['method'],
      data: Map<String, dynamic>.from(json['data']),
      timestamp: DateTime.parse(json['timestamp']),
      retryCount: json['retryCount'] ?? 0,
    );
  }
}
