import 'package:dio/dio.dart';
import 'package:logger/Logger.dart';

import '../../utils/logger.dart';

class LoggingInterceptor extends Interceptor {
  final Logger _logger = getLogger('DioLogger');

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _logger.i('🚀 ${options.method} ${options.uri}');
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _logger.i('✅ ${response.statusCode} ${response.requestOptions.uri}');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _logger.e('❌ ${err.response?.statusCode} ${err.requestOptions.uri}');
    if (err.response != null) {
      _logger.e('Error data: ${err.response?.data}');
    }
    super.onError(err, handler);
  }
}
