import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../../core/constants/storage_keys.dart';
import '../../../core/errors/exceptions.dart';
import '../../models/profile_model.dart';

abstract class ProfileLocalDataSource {
  Future<void> cacheCurrentProfile(ProfileModel profile);
  Future<ProfileModel?> getCurrentProfile();
  Future<void> clearCurrentProfile();
  Future<void> cacheProfiles(List<ProfileModel> profiles);
  Future<List<ProfileModel>?> getCachedProfiles();
  Future<void> clearProfiles();
}

class ProfileLocalDataSourceImpl implements ProfileLocalDataSource {
  final SharedPreferences sharedPreferences;

  ProfileLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<void> cacheCurrentProfile(ProfileModel profile) async {
    try {
      await sharedPreferences.setString(StorageKeys.currentProfileId, profile.uuid);
      await sharedPreferences.setString(StorageKeys.currentProfileName, profile.name);
    } catch (e) {
      throw CacheException(message: 'Failed to cache current profile');
    }
  }

  @override
  Future<ProfileModel?> getCurrentProfile() async {
    try {
      final profileId = sharedPreferences.getString(StorageKeys.currentProfileId);
      if (profileId == null) return null;

      final profilesJson = sharedPreferences.getString(StorageKeys.profilesList);
      if (profilesJson == null) return null;

      final List<dynamic> profilesList = json.decode(profilesJson);
      final profileData = profilesList.firstWhere(
        (p) => p['uuid'] == profileId,
        orElse: () => null,
      );

      if (profileData == null) return null;
      return ProfileModel.fromJson(profileData);
    } catch (e) {
      throw CacheException(message: 'Failed to get current profile');
    }
  }

  @override
  Future<void> clearCurrentProfile() async {
    try {
      await sharedPreferences.remove(StorageKeys.currentProfileId);
      await sharedPreferences.remove(StorageKeys.currentProfileName);
    } catch (e) {
      throw CacheException(message: 'Failed to clear current profile');
    }
  }

  @override
  Future<void> cacheProfiles(List<ProfileModel> profiles) async {
    try {
      final profilesJson = json.encode(profiles.map((p) => p.toJson()).toList());
      await sharedPreferences.setString(StorageKeys.profilesList, profilesJson);
    } catch (e) {
      throw CacheException(message: 'Failed to cache profiles');
    }
  }

  @override
  Future<List<ProfileModel>?> getCachedProfiles() async {
    try {
      final profilesJson = sharedPreferences.getString(StorageKeys.profilesList);
      if (profilesJson == null) return null;

      final List<dynamic> profilesList = json.decode(profilesJson);
      return profilesList.map((json) => ProfileModel.fromJson(json)).toList();
    } catch (e) {
      throw CacheException(message: 'Failed to get cached profiles');
    }
  }

  @override
  Future<void> clearProfiles() async {
    try {
      await sharedPreferences.remove(StorageKeys.profilesList);
    } catch (e) {
      throw CacheException(message: 'Failed to clear profiles');
    }
  }
}
