import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'error_response.freezed.dart';
part 'error_response.g.dart';

@freezed
@HiveType(typeId: 9)
abstract class ErrorResponse with _$ErrorResponse {
  @HiveField(0)
  factory ErrorResponse({
    required int? statusCode,
    required String? message,
    dynamic details,
    String? errorCode,
    Map<String, dynamic>? meta,
  }) = _ErrorResponse;

  factory ErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$ErrorResponseFromJson(json);
}
