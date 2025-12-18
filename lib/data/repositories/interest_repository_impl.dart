import 'package:dartz/dartz.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../core/network/network_info.dart';
import '../data_sources/remote/interest_remote_data_source.dart';
import '../models/interest_model.dart';

abstract class InterestRepository {
  Future<Either<Failure, Map<String, List<InterestModel>>>> getInterests();
}

class InterestRepositoryImpl implements InterestRepository {
  final InterestRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  InterestRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, Map<String, List<InterestModel>>>> getInterests() async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final interests = await remoteDataSource.getInterests();
      return Right(interests);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }
}
