import 'package:json_annotation/json_annotation.dart';

import '../../core/utils/logger.dart';

/// Converts `String` (ISO 8601) to `DateTime` (non-nullable)
/// Example: "2025-11-05T04:43:36.400Z" to DateTime
class Iso8601DateTimeConverter implements JsonConverter<DateTime, String> {
  const Iso8601DateTimeConverter();

  @override
  DateTime fromJson(String json) {
    if (json.isEmpty) {
      // Return current time as fallback if string is empty
      return DateTime.now().toLocal();
    }
    try {
      return DateTime.parse(json).toLocal();
    } catch (e) {
      // Log or handle invalid date format
      logger.e('Invalid DateTime format: $json, using now()');
      return DateTime.now().toLocal();
    }
  }

  @override
  String toJson(DateTime object) {
    return object.toUtc().toIso8601String();
  }
}

/// Converts `String?` (ISO 8601) to `DateTime?` (nullable)
/// Handles `null`, empty string, or invalid format safely
class NullableIso8601DateTimeConverter
    implements JsonConverter<DateTime?, String?> {
  const NullableIso8601DateTimeConverter();

  @override
  DateTime? fromJson(String? json) {
    if (json == null || json.isEmpty || json == 'null') {
      return null;
    }
    try {
      final parsed = DateTime.tryParse(json);
      return parsed?.toLocal();
    } catch (e) {
      logger.e('Failed to parse DateTime: $json');
      return null;
    }
  }

  @override
  String? toJson(DateTime? object) {
    if (object == null) return null;
    return object.toUtc().toIso8601String();
  }
}
