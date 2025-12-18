import 'package:dio/dio.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/errors/exceptions.dart';
import '../../../core/network/dio_client.dart';
import '../../models/profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<List<ProfileModel>> getProfiles();
  Future<ProfileModel> getProfile(String uuid);
  Future<ProfileModel> createProfile(Map<String, dynamic> data);
  Future<ProfileModel> updateProfile(String uuid, Map<String, dynamic> data);
  Future<void> deleteProfile(String uuid);
  Future<ProfileModel> switchProfile(String uuid, String? pin);
  Future<Map<String, dynamic>> getProfileStatistics(String uuid);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final DioClient dioClient;

  ProfileRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<ProfileModel>> getProfiles() async {
    try {
      final response = await dioClient.get(ApiConstants.profiles);
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => ProfileModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<ProfileModel> getProfile(String uuid) async {
    try {
      final response = await dioClient.get(ApiConstants.profileDetail(uuid));
      final profileData = response.data['data'] ?? response.data;
      return ProfileModel.fromJson(profileData);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<ProfileModel> createProfile(Map<String, dynamic> data) async {
    try {
      final response = await dioClient.post(
        ApiConstants.profiles,
        data: data,
      );
      final profileData = response.data['data'] ?? response.data;
      return ProfileModel.fromJson(profileData);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<ProfileModel> updateProfile(String uuid, Map<String, dynamic> data) async {
    try {
      final response = await dioClient.put(
        ApiConstants.profileDetail(uuid),
        data: data,
      );
      final profileData = response.data['data'] ?? response.data;
      return ProfileModel.fromJson(profileData);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> deleteProfile(String uuid) async {
    try {
      await dioClient.delete(ApiConstants.profileDetail(uuid));
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<ProfileModel> switchProfile(String uuid, String? pin) async {
    try {
      final response = await dioClient.post(
        ApiConstants.switchProfile(uuid),
        data: pin != null ? {'pin': pin} : null,
      );
      // API returns {"message": "...", "data": {...}}
      final profileData = response.data['data'] ?? response.data;
      return ProfileModel.fromJson(profileData);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<Map<String, dynamic>> getProfileStatistics(String uuid) async {
    try {
      final response = await dioClient.get(ApiConstants.profileStatistics(uuid));
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException error) {
    if (error.response != null) {
      final statusCode = error.response!.statusCode;
      final message = error.response!.data['message'] ?? 'An error occurred';

      switch (statusCode) {
        case 401:
          return UnauthorizedException(message: message);
        case 404:
          return NotFoundException(message: message);
        case 422:
          final errors = error.response!.data['errors'] as Map<String, dynamic>?;
          return ValidationException(
            errors: errors?.map((key, value) => MapEntry(key, List<String>.from(value))) ?? {},
          );
        default:
          return ServerException(message: message, statusCode: statusCode);
      }
    } else {
      return NetworkException(message: 'No internet connection');
    }
  }
}
