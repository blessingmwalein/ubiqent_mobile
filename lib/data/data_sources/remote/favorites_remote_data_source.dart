import 'package:dio/dio.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/errors/exceptions.dart';
import '../../../core/network/dio_client.dart';
import '../../models/favorite_model.dart';

abstract class FavoritesRemoteDataSource {
  Future<List<FavoriteModel>> getFavorites(int profileId);
  Future<Map<String, dynamic>> toggleFavorite(int contentId, int profileId);
}

class FavoritesRemoteDataSourceImpl implements FavoritesRemoteDataSource {
  final DioClient dioClient;

  FavoritesRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<FavoriteModel>> getFavorites(int profileId) async {
    try {
      final response = await dioClient.get(
        ApiConstants.favorites,
        queryParameters: {'profile_id': profileId},
      );

      final data = response.data['data'] as List;
      return data
          .map((item) => FavoriteModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException(
          message: e.response?.data['message'] ?? 'Unauthorized',
        );
      }
      throw ServerException(
        message: e.response?.data['message'] ?? 'Failed to fetch favorites',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  @override
  Future<Map<String, dynamic>> toggleFavorite(int contentId, int profileId) async {
    try {
      final response = await dioClient.post(
        ApiConstants.favoriteToggle(contentId.toString()),
        data: {'profile_id': profileId},
      );

      return {
        'is_favorited': response.data['data']['is_favorited'] as bool,
        'message': response.data['message'] as String,
      };
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw UnauthorizedException(
          message: e.response?.data['message'] ?? 'Unauthorized',
        );
      }
      throw ServerException(
        message: e.response?.data['message'] ?? 'Failed to toggle favorite',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }
}
