import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/models.dart';

class UserActiveSessionConverter
    implements JsonConverter<List<ActiveSession>, List<dynamic>> {
  const UserActiveSessionConverter();

  @override
  List<ActiveSession> fromJson(List<dynamic> data) {
    return data
        .map((json) => ActiveSession.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  List<dynamic> toJson(List<ActiveSession> object) {
    return object.map((session) => session.toJson()).toList();
  }
}
