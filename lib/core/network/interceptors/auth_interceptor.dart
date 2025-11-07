import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/providers.dart';
import '../../utils/utils.dart';
import '../dio_client.dart';

class AuthInterceptor extends Interceptor {
  final Ref _ref;

  AuthInterceptor(this._ref);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      if (_shouldSkipAuth(options.path)) {
        return handler.next(options);
      }

      // CRITICAL FIX: Get fresh tokens from secure storage for every request
      // This ensures we always have the latest tokens, even if state is not updated yet
      final storage = _ref.read(secureStorageProvider);
      final accessToken = await storage.read(key: 'accessToken');

      // Only add auth header if we have a token
      if (accessToken != null && accessToken.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $accessToken';
        logger.d('🔑 Auth header added for: ${options.path}');
      } else {
        logger.w('🔐 No auth token available for: ${options.path}');
        // Don't throw error here, let the server handle it
      }
    } catch (e) {
      logger.e('❌ Error in auth interceptor: $e');
      // Continue without auth header if there's an error
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Check if it's a 401 error that should trigger token refresh
    if (_shouldRefreshToken(err)) {
      await _handleTokenRefresh(err, handler);
      return;
    }

    handler.next(err);
  }

  bool _shouldSkipAuth(String path) {
    final skipPaths = [
      '/auth/login',
      '/auth/register',
      '/auth/verify-email',
      '/auth/resend-otp',
      '/auth/refresh-token',
      '/auth/forgot-password',
    ];

    return skipPaths.any((skipPath) => path.contains(skipPath));
  }

  bool _shouldRefreshToken(DioException err) {
    // Only handle 401 status code for authenticated endpoints
    if (err.response?.statusCode != 401) {
      return false;
    }

    // Don't refresh token for auth endpoints
    if (_shouldSkipAuth(err.requestOptions.path)) {
      return false;
    }

    // Check response data to determine if it's a token expiration error
    final responseData = err.response?.data;
    if (responseData is Map<String, dynamic>) {
      final message = responseData['message']?.toString().toLowerCase() ?? '';
      final error = responseData['error']?.toString().toLowerCase() ?? '';

      // Refresh token for these specific cases
      final refreshableMessages = [
        'access token has expired',
        'invalid or expired access token',
        'token expired',
        'jwt expired',
        'unauthorized',
        'invalid token',
      ];

      final shouldRefresh = refreshableMessages
          .any((msg) => message.contains(msg) || error.contains(msg));

      if (!shouldRefresh) {
        logger.w('🔐 Non-refreshable 401 error: $message');
      }

      return shouldRefresh;
    }

    // Default to refreshing if we can't determine the message
    return true;
  }

  Future<void> _handleTokenRefresh(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    try {
      logger.i('🔄 Attempting token refresh due to 401 error');

      final authNotifier = _ref.read(authNotifierProvider.notifier);
      final refreshSuccess = await authNotifier.refreshToken();

      if (refreshSuccess) {
        // Get fresh token from secure storage after refresh
        final storage = _ref.read(secureStorageProvider);
        final newAccessToken = await storage.read(key: 'accessToken');

        if (newAccessToken != null && newAccessToken.isNotEmpty) {
          logger.i('✅ Token refresh successful, retrying request');

          // Update the original request with new token
          err.requestOptions.headers['Authorization'] =
              'Bearer $newAccessToken';

          final dio = _ref.read(dioClientProvider).dio;
          final response = await dio.fetch(err.requestOptions);
          return handler.resolve(response);
        } else {
          logger.e('❌ Token refresh failed - no access token after refresh');
          await authNotifier.logout();
        }
      } else {
        logger.e('❌ Token refresh failed - refresh token invalid');
        await authNotifier.logout();
      }
    } catch (e) {
      logger.e('❌ Token refresh error: $e');
      await _ref.read(authNotifierProvider.notifier).logout();
    }

    // If we reach here, token refresh failed - proceed with original error
    handler.next(err);
  }
}
