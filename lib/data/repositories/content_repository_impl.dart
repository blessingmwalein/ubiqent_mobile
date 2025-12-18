import 'package:dartz/dartz.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../core/network/network_info.dart';
import '../data_sources/remote/content_remote_data_source.dart';
import '../models/category_model.dart';
import '../models/content_model.dart';

abstract class ContentRepository {
  Future<Either<Failure, List<ContentModel>>> getContent({int page = 1, int perPage = 20});
  Future<Either<Failure, ContentModel>> getContentDetail(String id);
  Future<Either<Failure, List<ContentModel>>> getFeaturedContent();
  Future<Either<Failure, List<ContentModel>>> getTrendingContent();
  Future<Either<Failure, List<ContentModel>>> getMostViewedContent();
  Future<Either<Failure, List<ContentModel>>> getRecentlyAddedContent();
  Future<Either<Failure, List<ContentModel>>> getNewReleases();
  Future<Either<Failure, List<ContentModel>>> getRecommendations();
  Future<Either<Failure, List<ContentModel>>> searchContent(String query);
  Future<Either<Failure, List<ContentModel>>> getContentByCategory(String categoryId);
  Future<Either<Failure, List<ContentModel>>> getContentByGenre(String slug);
  Future<Either<Failure, List<ContentModel>>> getContentByType(String type);
  Future<Either<Failure, List<ContentModel>>> getSimilarContent(String id);
  Future<Either<Failure, List<CategoryModel>>> getCategories();
}

class ContentRepositoryImpl implements ContentRepository {
  final ContentRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ContentRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<ContentModel>>> getContent({int page = 1, int perPage = 20}) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final content = await remoteDataSource.getContent(page: page, perPage: perPage);
      return Right(content);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, ContentModel>> getContentDetail(String id) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final content = await remoteDataSource.getContentDetail(id);
      return Right(content);
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ContentModel>>> getFeaturedContent() async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final content = await remoteDataSource.getFeaturedContent();
      return Right(content);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ContentModel>>> getTrendingContent() async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final content = await remoteDataSource.getTrendingContent();
      print('Repository: Trending content fetched - ${content.length} items');
      return Right(content);
    } on ServerException catch (e) {
      print('Repository: Trending failed - ${e.message}');
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      print('Repository: Trending unexpected error - $e');
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ContentModel>>> getMostViewedContent() async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final content = await remoteDataSource.getMostViewedContent();
      return Right(content);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ContentModel>>> getRecentlyAddedContent() async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final content = await remoteDataSource.getRecentlyAddedContent();
      return Right(content);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ContentModel>>> getNewReleases() async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final content = await remoteDataSource.getNewReleases();
      return Right(content);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ContentModel>>> getRecommendations() async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final content = await remoteDataSource.getRecommendations();
      return Right(content);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ContentModel>>> searchContent(String query) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final content = await remoteDataSource.searchContent(query);
      return Right(content);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ContentModel>>> getContentByCategory(String categoryId) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final content = await remoteDataSource.getContentByCategory(categoryId);
      return Right(content);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ContentModel>>> getContentByGenre(String slug) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final content = await remoteDataSource.getContentByGenre(slug);
      return Right(content);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ContentModel>>> getContentByType(String type) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final content = await remoteDataSource.getContentByType(type);
      print('Repository: Content by type "$type" fetched - ${content.length} items');
      return Right(content);
    } catch (e) {
      print('Repository: Content by type "$type" error - $e');
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<ContentModel>>> getSimilarContent(String id) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final content = await remoteDataSource.getSimilarContent(id);
      return Right(content);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<CategoryModel>>> getCategories() async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final categories = await remoteDataSource.getCategories();
      return Right(categories);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }
}
