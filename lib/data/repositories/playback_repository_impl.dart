import 'package:dartz/dartz.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../core/network/network_info.dart';
import '../data_sources/remote/playback_remote_data_source.dart';
import '../models/playback_token_model.dart';

abstract class PlaybackRepository {
  Future<Either<Failure, PlaybackTokenModel>> requestPlaybackToken(PlaybackTokenRequest request);
  Future<Either<Failure, String>> getStreamUrl(String token);
  Future<Either<Failure, String>> getHlsManifest(String token);
  Future<Either<Failure, PlaybackHlsResponse>> getHlsData(String token);
  Future<Either<Failure, bool>> validateToken(String token);
  Future<Either<Failure, List<String>>> getQualityOptions(String contentId);
  Future<Either<Failure, void>> updateProgress(Map<String, dynamic> data);
  Future<Either<Failure, Map<String, dynamic>>> getResumePosition(String contentId, String profileId);
  Future<Either<Failure, void>> reportError(Map<String, dynamic> data);
}

class PlaybackRepositoryImpl implements PlaybackRepository {
  final PlaybackRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  PlaybackRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, PlaybackTokenModel>> requestPlaybackToken(
    PlaybackTokenRequest request,
  ) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final token = await remoteDataSource.requestPlaybackToken(request);
      return Right(token);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, String>> getStreamUrl(String token) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final url = await remoteDataSource.getStreamUrl(token);
      return Right(url);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, String>> getHlsManifest(String token) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final url = await remoteDataSource.getHlsManifest(token);
      return Right(url);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, PlaybackHlsResponse>> getHlsData(String token) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final hlsData = await remoteDataSource.getHlsData(token);
      return Right(hlsData);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, bool>> validateToken(String token) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final isValid = await remoteDataSource.validateToken(token);
      return Right(isValid);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<String>>> getQualityOptions(String contentId) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final qualities = await remoteDataSource.getQualityOptions(contentId);
      return Right(qualities);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> updateProgress(Map<String, dynamic> data) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      await remoteDataSource.updateProgress(data);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getResumePosition(
    String contentId,
    String profileId,
  ) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final position = await remoteDataSource.getResumePosition(contentId, profileId);
      return Right(position);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> reportError(Map<String, dynamic> data) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      await remoteDataSource.reportError(data);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }
}
