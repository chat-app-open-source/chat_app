import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logger/Logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:rxdart/rxdart.dart';

import '../utils/logger.dart';

part 'connectivity_service.g.dart';

@Riverpod(keepAlive: true)
ConnectivityService connectivityService(Ref ref) {
  return ConnectivityService();
}

class ConnectivityService {
  final Logger _logger = getLogger('ConnectivityService');
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  final _connectionController = BehaviorSubject<bool>.seeded(true);

  Stream<bool> get onConnectivityChanged => _connectionController.stream;
  bool get currentStatus => _connectionController.value;

  ConnectivityService() {
    _initialize();
  }

  Future<void> _initialize() async {
    // Get initial status
    await _checkConnection();

    // Listen for changes
    _subscription = _connectivity.onConnectivityChanged
        .debounceTime(const Duration(milliseconds: 500))
        .listen((List<ConnectivityResult> results) async {
      await _checkConnection(results: results);
    });
  }

  Future<bool> isConnected() async {
    return _connectionController.value;
  }

  bool hasConnection(List<ConnectivityResult> results) {
    return results.any((result) =>
        result == ConnectivityResult.wifi ||
        result == ConnectivityResult.mobile ||
        result == ConnectivityResult.ethernet);
  }

  Future<void> _checkConnection({List<ConnectivityResult>? results}) async {
    try {
      final connectivityResults =
          results ?? await _connectivity.checkConnectivity();
      final hasConnectivity = hasConnection(connectivityResults);

      if (hasConnectivity) {
        // Verify actual internet connection
        final hasInternet = await _verifyInternetConnection();
        if (_connectionController.value != hasInternet) {
          _connectionController.add(hasInternet);
          _logger.i(hasInternet
              ? '🌐 Connected to internet'
              : '📵 No internet access');
        }
      } else {
        if (_connectionController.value != false) {
          _connectionController.add(false);
          _logger.i('📵 No network connection');
        }
      }
    } catch (e) {
      _logger.e('Error checking connectivity: $e');
      if (_connectionController.value != false) {
        _connectionController.add(false);
      }
    }
  }

  Future<bool> _verifyInternetConnection() async {
    try {
      final result = await InternetAddress.lookup('google.com')
          .timeout(const Duration(seconds: 3));
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  void dispose() {
    _subscription?.cancel();
    _connectionController.close();
    _logger.i('🛑 ConnectivityService disposed');
  }
}
