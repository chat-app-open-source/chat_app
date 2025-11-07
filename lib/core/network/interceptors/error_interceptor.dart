import 'package:dio/dio.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Transform specific errors
    if (err.type == DioExceptionType.connectionError) {
      // You can transform the error here if needed
    } else if (err.type == DioExceptionType.receiveTimeout) {
      // Handle timeout errors
    }

    handler.next(err);
  }
}
