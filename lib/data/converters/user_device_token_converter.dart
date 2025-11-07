import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/user/device_token.dart';

class UserDeviceTokenConverter
    implements JsonConverter<List<DeviceToken>, Object?> {
  const UserDeviceTokenConverter();

  @override
  List<DeviceToken> fromJson(Object? data) {
    if (data == null || data is! List) {
      return <DeviceToken>[];
    }

    return data
        .whereType<Map<String, dynamic>>()
        .map((json) => DeviceToken.fromJson(json))
        .toList();
  }

  @override
  List<Map<String, dynamic>> toJson(List<DeviceToken> object) {
    return object.map((token) => token.toJson()).toList();
  }
}
