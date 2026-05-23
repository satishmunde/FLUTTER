import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:template/core/storage/app_database.dart';
import 'package:template/core/storage/secure_storage.dart';
import 'package:template/features/auth/data/models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> saveUserSession(UserModel user);
  Future<UserModel?> getUserSession();
  Future<void> clearUserSession();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SecureStorageService _secureStorage;
  final AppDatabase _database;

  AuthLocalDataSourceImpl(this._secureStorage, this._database);

  @override
  Future<void> saveUserSession(UserModel user) async {
    // Save to Secure Storage
    if (user.token != null) {
      await _secureStorage.saveAuthToken(user.token!);
    }
    await _secureStorage.saveUserMetadata(json.encode(user.toJson()));

    // Cache in Drift Database
    await _database.into(_database.cachedUsers).insertOnConflictUpdate(
          CachedUsersCompanion(
            uid: Value(user.id),
            email: Value(user.email),
            displayName: Value(
              user.firstName != null ? '${user.firstName} ${user.lastName ?? ""}'.trim() : null,
            ),
            role: Value(user.role ?? 'user'),
            lastLogin: Value(DateTime.now()),
          ),
        );
  }

  @override
  Future<UserModel?> getUserSession() async {
    final userJson = await _secureStorage.getUserMetadata();
    if (userJson != null) {
      try {
        return UserModel.fromJson(json.decode(userJson) as Map<String, dynamic>);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  @override
  Future<void> clearUserSession() async {
    await _secureStorage.deleteAuthToken();
    await _secureStorage.clearAll();
    await _database.delete(_database.cachedUsers).go();
  }
}
