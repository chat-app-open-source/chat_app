import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/user/credential.dart';

class UserCredentialConverter
    implements JsonConverter<List<Credential>, Object?> {
  const UserCredentialConverter();

  @override
  List<Credential> fromJson(Object? data) {
    // Handle null, non-list, or invalid items
    if (data == null || data is! List) {
      return <Credential>[];
    }

    return data
        .whereType<Map<String, dynamic>>()
        .map((json) => Credential.fromJson(json))
        .toList();
  }

  @override
  List<Map<String, dynamic>> toJson(List<Credential> object) {
    return object.map((credential) => credential.toJson()).toList();
  }
}
