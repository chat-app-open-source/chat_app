import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/models.dart';

class UserCredentialConverter
    implements JsonConverter<List<Credential>, List<dynamic>> {
  const UserCredentialConverter();

  @override
  List<Credential> fromJson(List<dynamic> data) {
    return data
        .map((json) => Credential.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  List<dynamic> toJson(List<Credential> object) {
    return object.map((credential) => credential.toJson()).toList();
  }
}
