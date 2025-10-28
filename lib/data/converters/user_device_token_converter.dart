import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/models.dart';

class UserDeviceTokenConverter
    implements JsonConverter<List<DeviceToken>, List<dynamic>> {
  const UserDeviceTokenConverter();

  @override
  List<DeviceToken> fromJson(List<dynamic> data) {
    return data
        .map((json) => DeviceToken.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  List<dynamic> toJson(List<DeviceToken> object) {
    return object.map((token) => token.toJson()).toList();
  }
}
