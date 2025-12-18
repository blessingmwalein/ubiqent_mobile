import 'package:dartz/dartz.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../core/network/network_info.dart';
import '../data_sources/local/profile_local_data_source.dart';
import '../data_sources/remote/profile_remote_data_source.dart';
import '../models/profile_model.dart';

abstract class ProfileRepository {
  Future<Either<Failure, List<ProfileModel>>> getProfiles();
  Future<Either<Failure, ProfileModel>> getProfile(String uuid);
  Future<Either<Failure, ProfileModel>> createProfile(Map<String, dynamic> data);
  Future<Either<Failure, ProfileModel>> updateProfile(String uuid, Map<String, dynamic> data);
  Future<Either<Failure, void>> deleteProfile(String uuid);
  Future<Either<Failure, ProfileModel>> switchProfile(String uuid, String? pin);
  Future<Either<Failure, Map<String, dynamic>>> getProfileStatistics(String uuid);
  Future<ProfileModel?> getCurrentProfile();
}

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;
  final ProfileLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  ProfileRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<ProfileModel>>> getProfiles() async {
    try {
      // Try to get from cache first
      final cachedProfiles = await localDataSource.getCachedProfiles();
      if (cachedProfiles != null && !await networkInfo.isConnected) {
        return Right(cachedProfiles);
      }

      // Fetch from remote
      final profiles = await remoteDataSource.getProfiles();
      await localDataSource.cacheProfiles(profiles);
      return Right(profiles);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      // Try to return cached profiles
      final cachedProfiles = await localDataSource.getCachedProfiles();
      if (cachedProfiles != null) {
        return Right(cachedProfiles);
      }
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, ProfileModel>> getProfile(String uuid) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final profile = await remoteDataSource.getProfile(uuid);
      return Right(profile);
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, ProfileModel>> createProfile(Map<String, dynamic> data) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final profile = await remoteDataSource.createProfile(data);
      
      // Refresh cached profiles
      final profiles = await remoteDataSource.getProfiles();
      await localDataSource.cacheProfiles(profiles);
      
      return Right(profile);
    } on ValidationException catch (e) {
      return Left(ValidationFailure(message: e.toString(), validationErrors: e.errors));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, ProfileModel>> updateProfile(String uuid, Map<String, dynamic> data) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final profile = await remoteDataSource.updateProfile(uuid, data);
      
      // Refresh cached profiles
      final profiles = await remoteDataSource.getProfiles();
      await localDataSource.cacheProfiles(profiles);
      
      return Right(profile);
    } on ValidationException catch (e) {
      return Left(ValidationFailure(message: e.toString(), validationErrors: e.errors));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteProfile(String uuid) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      await remoteDataSource.deleteProfile(uuid);
      
      // Refresh cached profiles
      final profiles = await remoteDataSource.getProfiles();
      await localDataSource.cacheProfiles(profiles);
      
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, ProfileModel>> switchProfile(String uuid, String? pin) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final profile = await remoteDataSource.switchProfile(uuid, pin);
      await localDataSource.cacheCurrentProfile(profile);
      return Right(profile);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getProfileStatistics(String uuid) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final stats = await remoteDataSource.getProfileStatistics(uuid);
      return Right(stats);
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<ProfileModel?> getCurrentProfile() async {
    try {
      return await localDataSource.getCurrentProfile();
    } catch (e) {
      return null;
    }
  }
}
