import 'dart:developer';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LocalStorage {
  final String _token = "token";
  final String _role = "role";
  final _storage = FlutterSecureStorage();
  String? _cachedRole;
  String? _cachedToken;

  Future<void> init() async {
    _cachedToken = await _storage.read(key: _token);
    log('Token initialized: $_cachedToken');
    _cachedRole = await _storage.read(key: _role);
  }

  Future<void> saveToken(String token) async {
    await Future.delayed(Duration(seconds: 1));
    await _storage.write(key: _token, value: token);
    _cachedToken = token;
    log('Token saved: $token');
    await Future.delayed(Duration(seconds: 1));
  }

  Future<void> saveRole(String role) async {
    await Future.delayed(Duration(seconds: 1));
    await _storage.write(key: _role, value: role);
    log('Role saved: $role');
    await Future.delayed(Duration(seconds: 1));
  }

  Future<String?> getTokenUser() async {
    await Future.delayed(Duration(seconds: 1));
    _cachedToken = await _storage.read(key: _token);
    log('Token retrieved: $_cachedToken');
    return _cachedToken;
  }

  String? getToken() {
    return _cachedToken;
  }

  String? getRoloe() {
    return _cachedRole;
  }

  Future<void> clearToken() async {
    await Future.delayed(Duration(seconds: 1));
    await _storage.delete(key: _token);
    log('Token cleared');
  }
}
