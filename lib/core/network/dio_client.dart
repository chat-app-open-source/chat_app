import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../config/app_config.dart';
import '../storage/hive_service.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/cache_interceptor.dart';
import 'interceptors/error_interceptor.dart';
import 'interceptors/logging_interceptor.dart';
import 'interceptors/retry_interceptor.dart';

part 'dio_client.g.dart';

@Riverpod(keepAlive: true)
DioClient dioClient(Ref ref) {
  return DioClient(ref);
}

class DioClient {
  final Ref _ref;
  late final Dio _dio;

  DioClient(this._ref) {
    _initializeDio();
  }

  void _initializeDio() {
    _dio = Dio(BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      headers: {
        'x-api-key': AppConfig.apiKey,
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'User-Agent': 'ChatApp/${AppConfig.flavor}',
      },
    ));

    _addInterceptors();
  }

  void _addInterceptors() {
    final hiveService = _ref.read(hiveServiceProvider);

    _dio.interceptors.addAll([
      LoggingInterceptor(),
      CacheInterceptor(hiveService),
      AuthInterceptor(_ref),
      RetryInterceptor(),
      ErrorInterceptor(),
    ]);
  }

  Dio get dio => _dio;

  Future<void> clearCache() async {
    final hiveService = _ref.read(hiveServiceProvider);
    await hiveService.apiCache.clear();
  }

  Future<void> clearCacheForEndpoint(String endpoint) async {
    final hiveService = _ref.read(hiveServiceProvider);
    final keysToRemove = <String>[];

    for (final key in hiveService.apiCache.keys) {
      if (key.toString().contains(endpoint)) {
        keysToRemove.add(key.toString());
      }
    }

    for (final key in keysToRemove) {
      await hiveService.apiCache.delete(key);
    }
  }
}
