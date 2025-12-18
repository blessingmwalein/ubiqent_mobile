import 'package:dio/dio.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/errors/exceptions.dart';
import '../../../core/network/dio_client.dart';
import '../../models/interest_model.dart';

abstract class InterestRemoteDataSource {
  Future<Map<String, List<InterestModel>>> getInterests();
}

class InterestRemoteDataSourceImpl implements InterestRemoteDataSource {
  final DioClient dioClient;

  InterestRemoteDataSourceImpl(this.dioClient);

  @override
  Future<Map<String, List<InterestModel>>> getInterests() async {
    try {
      final response = await dioClient.get(ApiConstants.interests);
      
      final data = response.data['data'] as Map<String, dynamic>;
      final Map<String, List<InterestModel>> interests = {};
      
      data.forEach((category, items) {
        interests[category] = (items as List)
            .map((item) => InterestModel.fromJson(item as Map<String, dynamic>))
            .toList();
      });
      
      return interests;
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException(
          message: e.response?.data['message'] ?? 'Unauthorized',
        );
      }
      throw ServerException(
        message: e.response?.data['message'] ?? 'Failed to fetch interests',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }
}
