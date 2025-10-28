import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive/hive.dart';

part 'no_api_response.freezed.dart';
part 'no_api_response.g.dart';

@freezed
abstract class NoApiResponse with _$NoApiResponse {
  factory NoApiResponse({
    @Default(false) bool isConnected,
    @Default('No internet connection') String message,
    @Default(null) DateTime? timestamp,
  }) = _NoApiResponse;

  factory NoApiResponse.fromJson(Map<String, dynamic> json) =>
      _$NoApiResponseFromJson(json);
}
