import 'dart:async';

import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logger/Logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../providers/providers.dart';
import '../network/connectivity_service.dart';
import '../network/dio_client.dart';
import '../storage/hive_service.dart';
import '../utils/logger.dart';
import 'sync_models.dart';
import 'user_sync_service.dart';

part 'sync_service.g.dart';

@Riverpod(keepAlive: true)
SyncService syncService(Ref ref) {
  return SyncService(ref);
}

class SyncService {
  final Ref _ref;
  final Logger _logger = getLogger('SyncService');

  Timer? _periodicSyncTimer;
  StreamSubscription<bool>? _connectivitySubscription;
  bool _isSyncing = false;
  final _syncController = StreamController<SyncEvent>.broadcast();

  static const _syncInterval = Duration(minutes: 2);
  static const _maxRetryCount = 3;

  int _successfulSyncs = 0;
  int _failedSyncs = 0;

  Stream<SyncEvent> get syncStream => _syncController.stream;

  SyncService(this._ref);

  Future<void> initialize() async {
    _startPeriodicSync();
    _startConnectivityListener();
    _logger.i('🔄 SyncService initialized');
  }

  void _startPeriodicSync() {
    _periodicSyncTimer = Timer.periodic(_syncInterval, (_) {
      if (!_isSyncing) {
        unawaited(_triggerSmartSync());
      }
    });
  }

  void _startConnectivityListener() {
    final connectivityService = _ref.read(connectivityServiceProvider);
    _connectivitySubscription =
        connectivityService.onConnectivityChanged.listen((isConnected) {
      if (isConnected && !_isSyncing) {
        _logger.i('🌐 Connectivity restored - triggering sync');
        unawaited(_triggerSmartSync());
      }
    });
  }

  Future<void> _triggerSmartSync() async {
    if (_isSyncing) {
      _logger.i('⏸️ Sync already in progress, skipping');
      return;
    }

    // Check if user is authenticated before syncing
    final authState = _ref.read(authNotifierProvider);
    if (!authState.isAuthenticated) {
      _logger.i('🔐 User not authenticated, skipping sync');
      return;
    }

    _isSyncing = true;
    _syncController.add(const SyncEvent.started());

    try {
      await _executeSyncCycle();
      _syncController.add(const SyncEvent.completed());
      _successfulSyncs++;
      _logger.i('✅ Smart sync completed successfully');
    } catch (e, stack) {
      _syncController.add(SyncEvent.failed(e.toString()));
      _failedSyncs++;
      _logger.e('❌ Smart sync failed', error: e, stackTrace: stack);
    } finally {
      _isSyncing = false;
    }
  }

  Future<void> _executeSyncCycle() async {
    // 1. Push local changes first
    await _processSyncQueue();

    // 2. Pull fresh data - handle errors gracefully
    await _pullFreshData();
  }

  Future<void> _processSyncQueue() async {
    final hiveService = _ref.read(hiveServiceProvider);
    final operations = await hiveService.getPendingSyncOperations();

    if (operations.isEmpty) {
      _logger.i('📭 Sync queue is empty');
      return;
    }

    _logger.i('🔄 Processing ${operations.length} queued operations');
    int processed = 0;
    int failed = 0;

    for (final operationData in operations) {
      try {
        final operation =
            SyncOperation.fromJson(Map<String, dynamic>.from(operationData));
        final success = await _executeQueuedOperation(operation);

        if (success) {
          await hiveService
              .removeSyncOperation(operation.timestamp.millisecondsSinceEpoch);
          processed++;
          _syncController
              .add(SyncEvent.progress(processed + failed, operations.length));
        } else {
          await _handleOperationRetry(operation);
          failed++;
        }
      } catch (e) {
        _logger.e('❌ Failed to process operation: $e');
        failed++;
      }
    }

    _logger.i(
        '🎯 Sync queue processed: $processed/${operations.length} successful, $failed failed');
  }

  Future<bool> _executeQueuedOperation(SyncOperation operation) async {
    if (operation.retryCount >= _maxRetryCount) {
      _logger.w('🗑️ Operation exceeded retry limit: ${operation.type}');
      return true; // Return true to remove from queue
    }

    try {
      final dio = _ref.read(dioClientProvider).dio;
      final response = await dio.request(
        operation.endpoint,
        data: operation.data,
        options: Options(method: operation.method),
      );

      return response.statusCode! >= 200 && response.statusCode! < 300;
    } catch (e) {
      _logger.e('❌ Operation execution failed: $e');
      return false;
    }
  }

  Future<void> _handleOperationRetry(SyncOperation operation) async {
    final hiveService = _ref.read(hiveServiceProvider);
    final updatedOperation = SyncOperation(
      type: operation.type,
      endpoint: operation.endpoint,
      method: operation.method,
      data: operation.data,
      timestamp: operation.timestamp,
      retryCount: operation.retryCount + 1,
    );

    await hiveService.queueSyncOperation(updatedOperation.toJson());
  }

  Future<void> _pullFreshData() async {
    try {
      // Check authentication again before pulling data
      final authState = _ref.read(authNotifierProvider);
      if (!authState.isAuthenticated) {
        _logger.i('🔐 User not authenticated, skipping data pull');
        return;
      }

      // Sync user data if needed - handle gracefully if endpoints don't exist
      final userSyncService = _ref.read(userSyncServiceProvider);
      await userSyncService.syncCurrentUserProfile();

      // Add other data types here as needed with proper error handling
    } catch (e) {
      _logger.e('Data pull failed: $e');
      // Continue with other sync operations - don't throw
    }
  }

  // Public API
  Future<void> queueOperation(SyncOperation operation) async {
    final hiveService = _ref.read(hiveServiceProvider);
    await hiveService.queueSyncOperation(operation.toJson());

    _logger.i('📥 Queued operation: ${operation.type} ${operation.endpoint}');

    // Trigger immediate sync if online and authenticated
    final connectivityService = _ref.read(connectivityServiceProvider);
    final authState = _ref.read(authNotifierProvider);

    if (await connectivityService.isConnected() && authState.isAuthenticated) {
      unawaited(_triggerSmartSync());
    }
  }

  Future<void> forceSync() => _triggerSmartSync();

  SyncStatus getSyncStatus() {
    final hiveService = _ref.read(hiveServiceProvider);
    final queueSize = hiveService.syncQueue.length;

    return SyncStatus(
      isSyncing: _isSyncing,
      queueSize: queueSize,
      lastSync: null, // You can implement this
      hasPendingChanges: queueSize > 0,
      successfulSyncs: _successfulSyncs,
      failedSyncs: _failedSyncs,
    );
  }

  void dispose() {
    _periodicSyncTimer?.cancel();
    _connectivitySubscription?.cancel();
    _syncController.close();
    _logger.i('🛑 SyncService disposed');
  }
}
