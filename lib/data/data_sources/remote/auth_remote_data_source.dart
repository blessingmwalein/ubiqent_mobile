import 'package:dio/dio.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/errors/exceptions.dart';
import '../../../core/network/dio_client.dart';
import '../../models/auth_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login(LoginRequest request);
  Future<AuthResponseModel> register(RegisterRequest request);
  Future<AuthResponseModel> socialLogin(SocialLoginRequest request);
  Future<void> logout();
  Future<AuthResponseModel> getCurrentUser();
  Future<void> forgotPassword(String email);
  Future<void> resetPassword(String email, String password, String token);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSourceImpl(this.dioClient);

  @override
  Future<AuthResponseModel> login(LoginRequest request) async {
    try {
      final response = await dioClient.post(
        ApiConstants.login,
        data: request.toJson(),
      );
      return AuthResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<AuthResponseModel> register(RegisterRequest request) async {
    try {
      final response = await dioClient.post(
        ApiConstants.register,
        data: request.toJson(),
      );
      return AuthResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<AuthResponseModel> socialLogin(SocialLoginRequest request) async {
    try {
      final response = await dioClient.post(
        ApiConstants.socialLogin,
        data: request.toJson(),
      );
      return AuthResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> logout() async {
    try {
      await dioClient.post(ApiConstants.logout);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<AuthResponseModel> getCurrentUser() async {
    try {
      final response = await dioClient.get(ApiConstants.me);
      // API returns {"data": {"user": {...}, "account": {...}}}
      return AuthResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> forgotPassword(String email) async {
    try {
      await dioClient.post(
        ApiConstants.forgotPassword,
        data: {'email': email},
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> resetPassword(String email, String password, String token) async {
    try {
      await dioClient.post(
        ApiConstants.resetPassword,
        data: {
          'email': email,
          'password': password,
          'password_confirmation': password,
          'token': token,
        },
      );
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
          return AuthenticationException(message: message);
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
