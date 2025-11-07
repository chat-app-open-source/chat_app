import 'package:dio/dio.dart';

import '../../storage/hive_service.dart';
import '../../utils/utils.dart';

class CacheInterceptor extends Interceptor {
  final HiveService _hiveService;

  CacheInterceptor(this._hiveService);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Only cache GET requests
    if (options.method != 'GET') {
      return handler.next(options);
    }

    // Skip cache for certain endpoints
    if (_shouldSkipCache(options)) {
      return handler.next(options);
    }

    // Check cache first
    final cachedResponse = await _getCachedResponse(options);
    if (cachedResponse != null) {
      return handler.resolve(cachedResponse);
    }

    handler.next(options);
  }

  @override
  Future<void> onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) async {
    // Cache successful GET responses
    if (response.requestOptions.method == 'GET' &&
        response.statusCode == 200 &&
        !_shouldSkipCache(response.requestOptions)) {
      await _cacheResponse(response);
    }
    handler.next(response);
  }

  bool _shouldSkipCache(RequestOptions options) {
    const noCachePaths = ['/auth/', '/sessions', '/logout'];
    return noCachePaths.any((path) => options.path.contains(path));
  }

  Future<Response?> _getCachedResponse(RequestOptions options) async {
    try {
      final cacheKey = _generateCacheKey(options);
      final cached = _hiveService.apiCache.get(cacheKey);

      if (cached != null) {
        final cachedAt = DateTime.parse(cached['cachedAt']);
        final cacheTTL = _getCacheTTL(options);

        if (DateTime.now().difference(cachedAt) < cacheTTL) {
          return Response(
            requestOptions: options,
            data: cached['data'],
            statusCode: 200,
            headers: Headers.fromMap({
              'x-cache': ['HIT']
            }),
          );
        } else {
          await _hiveService.apiCache.delete(cacheKey);
        }
      }
    } catch (e) {
      logger.e('❌ Failed to get cached response: $e');
    }
    return null;
  }

  Future<void> _cacheResponse(Response response) async {
    try {
      final cacheKey = _generateCacheKey(response.requestOptions);
      await _hiveService.apiCache.put(cacheKey, {
        'data': response.data,
        'cachedAt': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      // Silent fail - caching is optional
    }
  }

  String _generateCacheKey(RequestOptions options) {
    final queryParams = options.queryParameters.entries
        .map((e) => '${e.key}=${e.value}')
        .join('&');
    return '${options.method}_${options.path}_$queryParams';
  }

  Duration _getCacheTTL(RequestOptions options) {
    if (options.path.contains('/user/')) {
      return const Duration(minutes: 5);
    } else if (options.path.contains('/messages')) {
      return const Duration(minutes: 1);
    }
    return const Duration(minutes: 3);
  }
}
