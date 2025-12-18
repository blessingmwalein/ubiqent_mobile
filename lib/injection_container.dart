import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/network/dio_client.dart';
import 'core/network/network_info.dart';
import 'data/data_sources/local/auth_local_data_source.dart';
import 'data/data_sources/local/profile_local_data_source.dart';
import 'data/data_sources/remote/auth_remote_data_source.dart';
import 'data/data_sources/remote/content_remote_data_source.dart';
import 'data/data_sources/remote/playback_remote_data_source.dart';
import 'data/data_sources/remote/profile_remote_data_source.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/content_repository_impl.dart';
import 'data/repositories/playback_repository_impl.dart';
import 'data/repositories/profile_repository_impl.dart';
import 'presentation/blocs/auth/auth_bloc.dart';
import 'presentation/blocs/content/content_bloc.dart';
import 'presentation/blocs/home/home_bloc.dart';
import 'presentation/blocs/playback/playback_bloc.dart';
import 'presentation/blocs/profile/profile_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // ============ BLoCs ============
  sl.registerFactory(() => AuthBloc(authRepository: sl()));
  sl.registerFactory(() => ProfileBloc(profileRepository: sl()));
  sl.registerFactory(() => ContentBloc(contentRepository: sl()));
  sl.registerFactory(() => HomeBloc(contentRepository: sl()));
  sl.registerFactory(() => PlaybackBloc(playbackRepository: sl()));

  // ============ Repositories ============
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton<ContentRepository>(
    () => ContentRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  sl.registerLazySingleton<PlaybackRepository>(
    () => PlaybackRepositoryImpl(
      remoteDataSource: sl(),
      networkInfo: sl(),
    ),
  );

  // ============ Data Sources ============
  // Remote Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<ContentRemoteDataSource>(
    () => ContentRemoteDataSourceImpl(sl()),
  );

  sl.registerLazySingleton<PlaybackRemoteDataSource>(
    () => PlaybackRemoteDataSourceImpl(sl()),
  );

  // Local Data Sources
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(
      secureStorage: sl(),
      sharedPreferences: sl(),
    ),
  );

  sl.registerLazySingleton<ProfileLocalDataSource>(
    () => ProfileLocalDataSourceImpl(sl()),
  );

  // ============ Core ============
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(sl()),
  );

  sl.registerLazySingleton(() => DioClient(sl()));

  // ============ External ============
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  sl.registerLazySingleton(() => const FlutterSecureStorage());

  sl.registerLazySingleton(() => Connectivity());
}
