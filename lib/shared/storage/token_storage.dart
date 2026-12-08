import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {

  final FlutterSecureStorage _storage;

  static const _accessKey = 'access_token';
  static const _refreshKey = 'refresh_token';

  new ({required this._storage});

  Future<String?> readAccess() async {
    try {
      String? token = await _storage.read(key: _accessKey);
      return token;      
    } 
    on PlatformException {
      await _storage.deleteAll();
      return null;
    }
  }

  Future<String?> readRefresh() async {
    try {
      String? token = await _storage.read(key: _refreshKey);
      return token;      
    } 
    on PlatformException {
      await _storage.deleteAll();
      return null;
    }
  }

  Future<void> saveTokens({required String access, required String refresh}) async {
    await _storage.write(key: _accessKey, value: access);
    await _storage.write(key: _refreshKey, value: refresh);
  }

  Future<void> clear() async {
    await _storage.deleteAll();
  }
}

final tokenStorageProvider = Provider<TokenStorage>((ref) => TokenStorage(storage: FlutterSecureStorage()),);