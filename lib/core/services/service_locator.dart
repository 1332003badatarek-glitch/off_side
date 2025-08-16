import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:off_side/core/utils/networking.dart';
import 'package:off_side/cubits/matches_cubit.dart';
import 'package:off_side/data/api/api_service.dart';
import 'package:off_side/data/repo/matches_repo.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerLazySingleton<Dio>(() => Networking.dioSettings());
  getIt.registerLazySingleton<ApiService>(() => ApiService(getIt<Dio>()));
  getIt.registerLazySingleton<MatchesRepo>(
    () => MatchesRepo(apiService: getIt<ApiService>()),
  );
  getIt.registerFactory<MatchesCubit>(() => MatchesCubit(getIt<MatchesRepo>()));
}
