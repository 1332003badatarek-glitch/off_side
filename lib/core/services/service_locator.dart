import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:off_side/core/constants/api_constants.dart';
import 'package:off_side/cubits/matches_cubit.dart';
import 'package:off_side/data/api/api_service.dart';
import 'package:off_side/data/repo/matches_repo.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerLazySingleton<Dio>(() => dioSettings());
  getIt.registerLazySingleton<ApiService>(() => ApiService(getIt<Dio>()));
  getIt.registerLazySingleton<MatchesRepo>(
    () => MatchesRepo(apiService: getIt<ApiService>()),
  );
  getIt.registerFactory<MatchesCubit>(() => MatchesCubit(getIt<MatchesRepo>()));
}

Dio dioSettings() {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(minutes: 1),
      sendTimeout: const Duration(minutes: 1),
      receiveTimeout: const Duration(minutes: 1),
      headers: {
        'x-rapidapi-key': apiKey,
        'x-rapidapi-host': 'v3.football.api-sports.io',
      },

      responseType: ResponseType.json,
      // baseUrl:
    ),
  );

  dio.interceptors.add(
    LogInterceptor(
      request: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      logPrint: print,
    ),
  );

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        log("🚀 Request to: ${options.uri}");
        return handler.next(options);
      },
    ),
  );

  return dio;
}
