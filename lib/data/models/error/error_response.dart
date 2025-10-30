import 'package:freezed_annotation/freezed_annotation.dart';

part 'error_response.freezed.dart';
part 'error_response.g.dart';

@freezed
abstract class APIErrorResponse with _$APIErrorResponse {
  const factory APIErrorResponse({
    required String status,
    required int statusCode,
    required String message,
    dynamic details,
    required Map<String, dynamic> meta,
    required String timestamp,
  }) = _APIErrorResponse;

  factory APIErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$APIErrorResponseFromJson(json);
}

@freezed
abstract class NetworkError with _$NetworkError {
  const factory NetworkError({
    required String message,
    required int statusCode,
    @Default(false) bool isInternetError,
  }) = _NetworkError;

  factory NetworkError.noInternet() => const NetworkError(
        message: 'No internet connection',
        statusCode: 0,
        isInternetError: true,
      );

  factory NetworkError.timeout() => const NetworkError(
        message: 'Request timeout',
        statusCode: 408,
        isInternetError: true,
      );

  factory NetworkError.serverError(String message) => NetworkError(
        message: message,
        statusCode: 500,
      );
}
