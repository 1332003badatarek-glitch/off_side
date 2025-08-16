import 'package:dio/dio.dart';
import 'package:off_side/core/errors/app_exceptions.dart';

class ExceptionHandler {
  static ApiExceptions apiExceptionHandler(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return const TimeOuteException();
        case DioExceptionType.badResponse:
          final statusCode = error.response?.statusCode ?? 0;
          if (statusCode == 401 || statusCode == 403) {
            return const UnauthorizedException();
          } else {
            return ServerException('status code : ${statusCode.toString()}');
          }
        case DioExceptionType.cancel:
          return const NetworkExceptions('Request was cancelled');
        case DioExceptionType.unknown:
          return const NetworkExceptions('No internet connection');
        case DioExceptionType.connectionError:
          return const NetworkExceptions(
            'Connection error: check your internet connection',
          );
        default:
          return UnexpectedException(error.toString());
      }
    } else {
      return UnauthorizedException(
        'oops there was an error... please try later',
      );
    }
  }
}
