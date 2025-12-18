import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/constants/storage_keys.dart';
import '../../../core/errors/exceptions.dart';
import '../../models/user_model.dart';
import '../../models/auth_response_model.dart';
import 'dart:convert';

abstract class AuthLocalDataSource {
  Future<void> cacheAuthToken(String token);
  Future<String?> getAuthToken();
  Future<void> clearAuthToken();
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getCachedUser();
  Future<void> cacheAccount(AccountDataModel account);
  Future<AccountDataModel?> getCachedAccount();
  Future<void> clearUser();
  Future<void> clearAccount();
  Future<bool> isLoggedIn();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage secureStorage;
  final SharedPreferences sharedPreferences;

  AuthLocalDataSourceImpl({
    required this.secureStorage,
    required this.sharedPreferences,
  });

  @override
  Future<void> cacheAuthToken(String token) async {
    try {
      await secureStorage.write(key: StorageKeys.accessToken, value: token);
      await sharedPreferences.setBool(StorageKeys.isLoggedIn, true);
    } catch (e) {
      throw CacheException(message: 'Failed to cache auth token');
    }
  }

  @override
  Future<String?> getAuthToken() async {
    try {
      return await secureStorage.read(key: StorageKeys.accessToken);
    } catch (e) {
      throw CacheException(message: 'Failed to get auth token');
    }
  }

  @override
  Future<void> clearAuthToken() async {
    try {
      await secureStorage.delete(key: StorageKeys.accessToken);
      await secureStorage.delete(key: StorageKeys.refreshToken);
      await sharedPreferences.setBool(StorageKeys.isLoggedIn, false);
    } catch (e) {
      throw CacheException(message: 'Failed to clear auth token');
    }
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    try {
      await sharedPreferences.setInt(StorageKeys.userId, user.id);
      await sharedPreferences.setString(StorageKeys.userEmail, user.email);
      await sharedPreferences.setString(StorageKeys.userName, user.name);
      if (user.role != null) {
        await sharedPreferences.setString(StorageKeys.userRole, user.role!);
      }
      if (user.avatarUrl != null) {
        await sharedPreferences.setString(StorageKeys.userAvatar, user.avatarUrl!);
      }
    } catch (e) {
      throw CacheException(message: 'Failed to cache user');
    }
  }

  @override
  Future<UserModel?> getCachedUser() async {
    try {
      final userId = sharedPreferences.getInt(StorageKeys.userId);
      if (userId == null) return null;

      final email = sharedPreferences.getString(StorageKeys.userEmail);
      final name = sharedPreferences.getString(StorageKeys.userName);
      final role = sharedPreferences.getString(StorageKeys.userRole);
      final avatarUrl = sharedPreferences.getString(StorageKeys.userAvatar);

      if (email == null || name == null || role == null) return null;

      return UserModel(
        id: userId,
        email: email,
        name: name,
        role: role,
        avatarUrl: avatarUrl,
        onboardingCompleted: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    } catch (e) {
      throw CacheException(message: 'Failed to get cached user');
    }
  }

  @override
  Future<void> cacheAccount(AccountDataModel account) async {
    try {
      final accountJson = jsonEncode(account.toJson());
      await sharedPreferences.setString(StorageKeys.accountData, accountJson);
    } catch (e) {
      throw CacheException(message: 'Failed to cache account');
    }
  }

  @override
  Future<AccountDataModel?> getCachedAccount() async {
    try {
      final accountJson = sharedPreferences.getString(StorageKeys.accountData);
      if (accountJson == null) return null;
      
      final accountMap = jsonDecode(accountJson) as Map<String, dynamic>;
      return AccountDataModel.fromJson(accountMap);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> clearAccount() async {
    try {
      await sharedPreferences.remove(StorageKeys.accountData);
    } catch (e) {
      throw CacheException(message: 'Failed to clear account');
    }
  }

  @override
  Future<void> clearUser() async {
    try {
      await sharedPreferences.remove(StorageKeys.userId);
      await sharedPreferences.remove(StorageKeys.userEmail);
      await sharedPreferences.remove(StorageKeys.userName);
      await sharedPreferences.remove(StorageKeys.userRole);
      await sharedPreferences.remove(StorageKeys.userAvatar);
      await clearAccount();
    } catch (e) {
      throw CacheException(message: 'Failed to clear user');
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      return sharedPreferences.getBool(StorageKeys.isLoggedIn) ?? false;
    } catch (e) {
      return false;
    }
  }
}
