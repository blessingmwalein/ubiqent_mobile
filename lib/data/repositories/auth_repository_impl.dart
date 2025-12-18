import 'package:dartz/dartz.dart';
import '../../core/errors/exceptions.dart';
import '../../core/errors/failures.dart';
import '../../core/network/network_info.dart';
import '../data_sources/local/auth_local_data_source.dart';
import '../data_sources/remote/auth_remote_data_source.dart';
import '../models/auth_response_model.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthResponseModel>> login(String email, String password);
  Future<Either<Failure, AuthResponseModel>> register(String name, String email, String password);
  Future<Either<Failure, AuthResponseModel>> socialLogin(String provider, String accessToken);
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, AuthResponseModel>> getCurrentUser();
  Future<Either<Failure, void>> forgotPassword(String email);
  Future<Either<Failure, void>> resetPassword(String email, String password, String token);
  Future<bool> isLoggedIn();
}

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, AuthResponseModel>> login(String email, String password) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final request = LoginRequest(
        email: email,
        password: password,
        deviceName: 'Flutter App',
      );
      final response = await remoteDataSource.login(request);
      
      // Cache auth token, user, and account
      await localDataSource.cacheAuthToken(response.accessToken);
      if (response.user != null) {
        await localDataSource.cacheUser(response.user!);
      }
      if (response.account != null) {
        await localDataSource.cacheAccount(response.account!);
      }
      
      return Right(response);
    } on AuthenticationException catch (e) {
      return Left(AuthenticationFailure(message: e.message));
    } on ValidationException catch (e) {
      return Left(ValidationFailure(message: e.toString(), validationErrors: e.errors));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      // log constole error
      
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, AuthResponseModel>> register(
    String name,
    String email,
    String password,
  ) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final request = RegisterRequest(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: password,
        deviceName: 'Flutter App',
      );
      final response = await remoteDataSource.register(request);
      
      // Cache auth token, user, and account
      await localDataSource.cacheAuthToken(response.accessToken);
      if (response.user != null) {
        await localDataSource.cacheUser(response.user!);
      }
      if (response.account != null) {
        await localDataSource.cacheAccount(response.account!);
      }
      
      return Right(response);
    } on ValidationException catch (e) {
      return Left(ValidationFailure(message: e.toString(), validationErrors: e.errors));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, AuthResponseModel>> socialLogin(
    String provider,
    String accessToken,
  ) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      final request = SocialLoginRequest(
        provider: provider,
        accessToken: accessToken,
        deviceName: 'Flutter App',
      );
      final response = await remoteDataSource.socialLogin(request);
      
      // Cache auth token, user, and account
      await localDataSource.cacheAuthToken(response.accessToken);
      if (response.user != null) {
        await localDataSource.cacheUser(response.user!);
      }
      if (response.account != null) {
        await localDataSource.cacheAccount(response.account!);
      }
      
      return Right(response);
    } on AuthenticationException catch (e) {
      return Left(AuthenticationFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      if (await networkInfo.isConnected) {
        await remoteDataSource.logout();
      }
      
      // Clear local data
      await localDataSource.clearAuthToken();
      await localDataSource.clearUser();
      
      return const Right(null);
    } catch (e) {
      // Even if remote logout fails, clear local data
      await localDataSource.clearAuthToken();
      await localDataSource.clearUser();
      return const Right(null);
    }
  }

  @override
  Future<Either<Failure, AuthResponseModel>> getCurrentUser() async {
    try {
      // Try to get from cache first
      final cachedUser = await localDataSource.getCachedUser();
      final cachedAccount = await localDataSource.getCachedAccount();
      
      if (cachedUser != null && !await networkInfo.isConnected) {
        // Return cached data wrapped in AuthResponseModel
        return Right(AuthResponseModel(
          data: AuthDataModel(
            user: cachedUser,
            account: cachedAccount ?? AccountDataModel(id: '', status: 'inactive'),
            token: await localDataSource.getAuthToken() ?? '',
          ),
        ));
      }

      // Fetch from remote
      final response = await remoteDataSource.getCurrentUser();
      
      // Cache user and account
      if (response.user != null) {
        await localDataSource.cacheUser(response.user!);
      }
      if (response.account != null) {
        await localDataSource.cacheAccount(response.account!);
      }
      
      return Right(response);
    } on UnauthorizedException catch (e) {
      return Left(UnauthorizedFailure(message: e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      // Try to return cached data
      final cachedUser = await localDataSource.getCachedUser();
      final cachedAccount = await localDataSource.getCachedAccount();
      
      if (cachedUser != null) {
        return Right(AuthResponseModel(
          data: AuthDataModel(
            user: cachedUser,
            account: cachedAccount ?? AccountDataModel(id: '', status: 'inactive'),
            token: await localDataSource.getAuthToken() ?? '',
          ),
        ));
      }
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> forgotPassword(String email) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      await remoteDataSource.forgotPassword(email);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> resetPassword(
    String email,
    String password,
    String token,
  ) async {
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure(message: 'No internet connection'));
    }

    try {
      await remoteDataSource.resetPassword(email, password, token);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    return await localDataSource.isLoggedIn();
  }
}
