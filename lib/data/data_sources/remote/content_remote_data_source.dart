import 'package:dio/dio.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/errors/exceptions.dart';
import '../../../core/network/dio_client.dart';
import '../../models/category_model.dart';
import '../../models/content_model.dart';

abstract class ContentRemoteDataSource {
  Future<List<ContentModel>> getContent({int page = 1, int perPage = 20});
  Future<ContentModel> getContentDetail(String id);
  Future<List<ContentModel>> getFeaturedContent();
  Future<List<ContentModel>> getTrendingContent();
  Future<List<ContentModel>> getMostViewedContent();
  Future<List<ContentModel>> getRecentlyAddedContent();
  Future<List<ContentModel>> getNewReleases();
  Future<List<ContentModel>> getRecommendations();
  Future<List<ContentModel>> searchContent(String query);
  Future<List<ContentModel>> getContentByCategory(String categoryId);
  Future<List<ContentModel>> getContentByGenre(String slug);
  Future<List<ContentModel>> getContentByType(String type);
  Future<List<ContentModel>> getSimilarContent(String id);
  Future<List<CategoryModel>> getCategories();
}

class ContentRemoteDataSourceImpl implements ContentRemoteDataSource {
  final DioClient dioClient;

  ContentRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<ContentModel>> getContent({int page = 1, int perPage = 20}) async {
    try {
      final response = await dioClient.get(
        ApiConstants.content,
        queryParameters: {'page': page, 'per_page': perPage},
      );
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => ContentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<ContentModel> getContentDetail(String id) async {
    try {
      final response = await dioClient.get(ApiConstants.contentDetail(id));
      return ContentModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ContentModel>> getFeaturedContent() async {
    try {
      final response = await dioClient.get(ApiConstants.featured);
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => ContentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ContentModel>> getTrendingContent() async {
    try {
      final response = await dioClient.get(ApiConstants.trending);
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => ContentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ContentModel>> getMostViewedContent() async {
    try {
      final response = await dioClient.get(ApiConstants.mostViewed);
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => ContentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ContentModel>> getRecentlyAddedContent() async {
    try {
      final response = await dioClient.get(ApiConstants.recentlyAdded);
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => ContentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ContentModel>> getNewReleases() async {
    try {
      final response = await dioClient.get(ApiConstants.newReleases);
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => ContentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ContentModel>> getRecommendations() async {
    try {
      final response = await dioClient.get(ApiConstants.recommendations);
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => ContentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ContentModel>> searchContent(String query) async {
    try {
      final response = await dioClient.get(
        ApiConstants.search,
        queryParameters: {'q': query},
      );
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => ContentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ContentModel>> getContentByCategory(String categoryId) async {
    try {
      final response = await dioClient.get(ApiConstants.byCategory(categoryId));
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => ContentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ContentModel>> getContentByGenre(String slug) async {
    try {
      final response = await dioClient.get(ApiConstants.byGenre(slug));
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => ContentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ContentModel>> getContentByType(String type) async {
    try {
      final response = await dioClient.get(
        ApiConstants.content,
        queryParameters: {'type': type, 'per_page': 20},
      );
      
      // Handle both paginated and non-paginated responses
      final List<dynamic> data = response.data['data'] ?? response.data;
      
      // Parse all content
      final allContent = data.map((json) => ContentModel.fromJson(json)).toList();
      
      // Filter by type on client side (backend filter not working properly)
      final filteredContent = allContent.where((content) => content.type == type).toList();
      
      return filteredContent;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ContentModel>> getSimilarContent(String id) async {
    try {
      final response = await dioClient.get(ApiConstants.similarContent(id));
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => ContentModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await dioClient.get(ApiConstants.categories);
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => CategoryModel.fromJson(json)).toList();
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
        default:
          return ServerException(message: message, statusCode: statusCode);
      }
    } else {
      return NetworkException(message: 'No internet connection');
    }
  }
}
