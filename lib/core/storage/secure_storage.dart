import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  final FlutterSecureStorage _storage;

  SecureStorageService([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'auth_user';

  /// Persists the Auth Token.
  Future<void> saveAuthToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  /// Retrives the persisted Auth Token.
  Future<String?> getAuthToken() async {
    return await _storage.read(key: _tokenKey);
  }

  /// Deletes the Auth Token (e.g. on logout).
  Future<void> deleteAuthToken() async {
    await _storage.delete(key: _tokenKey);
  }

  /// Saves complete user metadata JSON string.
  Future<void> saveUserMetadata(String userJson) async {
    await _storage.write(key: _userKey, value: userJson);
  }

  /// Retrieves cached user metadata.
  Future<String?> getUserMetadata() async {
    return await _storage.read(key: _userKey);
  }

  /// Clears all keys stored in secure storage.
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}
