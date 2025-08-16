import 'dart:developer';

import 'package:dio/dio.dart';


class Networking {

static const baseUrl = 'https://v3.football.api-sports.io';
static const apiKey = '601e799234904b92b135298f50e380a6';


static  Dio dioSettings() {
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
}
