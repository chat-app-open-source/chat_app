import 'dart:convert';
import 'dart:typed_data';

import 'package:json_annotation/json_annotation.dart';

class Uint8ListConverter implements JsonConverter<Uint8List, dynamic> {
  const Uint8ListConverter();

  @override
  Uint8List fromJson(dynamic data) {
    if (data is String) {
      return base64Decode(data);
    } else if (data is List<int>) {
      return Uint8List.fromList(data);
    }
    throw FormatException('Invalid Uint8List data');
  }

  @override
  dynamic toJson(Uint8List object) => base64Encode(object);
}
