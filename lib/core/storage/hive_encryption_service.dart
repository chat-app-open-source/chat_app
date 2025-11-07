import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:logger/Logger.dart';

class HiveEncryptionService {
  final Logger _logger;
  final _secure = const FlutterSecureStorage();

  HiveEncryptionService(this._logger);

  Future<List<int>> _getKey() async {
    String? k = await _secure.read(key: 'hive_enc_key');
    if (k == null) {
      final key = Hive.generateSecureKey();
      k = base64Url.encode(key);
      await _secure.write(key: 'hive_enc_key', value: k);
    }
    return base64Url.decode(k);
  }

  Future<Box<T>> openEncryptedBox<T>(String name) async {
    try {
      return await Hive.openBox<T>(name,
          encryptionCipher: HiveAesCipher(await _getKey()));
    } catch (e) {
      _logger.w('Using unencrypted box: $e');
      return await Hive.openBox<T>(name);
    }
  }
}
