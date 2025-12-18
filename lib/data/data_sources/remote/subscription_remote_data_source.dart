import 'package:dio/dio.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/errors/exceptions.dart';
import '../../../core/network/dio_client.dart';
import '../../models/package_model.dart';
import '../../models/subscription_model.dart';

abstract class SubscriptionRemoteDataSource {
  Future<SubscriptionModel?> getSubscription();
  Future<List<PackageModel>> getPackages();
  Future<SubscriptionModel> cancelSubscription();
  Future<SubscriptionModel> renewSubscription();
}

class SubscriptionRemoteDataSourceImpl implements SubscriptionRemoteDataSource {
  final DioClient dioClient;

  SubscriptionRemoteDataSourceImpl(this.dioClient);

  @override
  Future<SubscriptionModel?> getSubscription() async {
    try {
      final response = await dioClient.get(ApiConstants.subscriptions);
      
      if (response.data['data'] == null) {
        return null;
      }
      
      return SubscriptionModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return null; // No subscription found
      }
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException(
          message: e.response?.data['message'] ?? 'Unauthorized',
        );
      }
      throw ServerException(
        message: e.response?.data['message'] ?? 'Failed to fetch subscription',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  @override
  Future<List<PackageModel>> getPackages() async {
    try {
      final response = await dioClient.get(ApiConstants.packages);
      
      final data = response.data['data'] as List;
      return data
          .map((item) => PackageModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException(
          message: e.response?.data['message'] ?? 'Unauthorized',
        );
      }
      throw ServerException(
        message: e.response?.data['message'] ?? 'Failed to fetch packages',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  @override
  Future<SubscriptionModel> cancelSubscription() async {
    try {
      final response = await dioClient.post(ApiConstants.subscriptionCancel);
      
      return SubscriptionModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException(
          message: e.response?.data['message'] ?? 'Unauthorized',
        );
      }
      throw ServerException(
        message: e.response?.data['message'] ?? 'Failed to cancel subscription',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  @override
  Future<SubscriptionModel> renewSubscription() async {
    try {
      final response = await dioClient.post(ApiConstants.subscriptionRenew);
      
      return SubscriptionModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException(
          message: e.response?.data['message'] ?? 'Unauthorized',
        );
      }
      throw ServerException(
        message: e.response?.data['message'] ?? 'Failed to renew subscription',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }
}
