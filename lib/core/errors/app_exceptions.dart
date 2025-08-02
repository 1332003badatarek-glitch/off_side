// ignore_for_file: public_member_api_docs, sort_constructors_first
abstract class AppExceptions implements Exception {
  final String message;
  const AppExceptions({required this.message});

  @override
  String toString() => message;
}

class NetworkExceptions extends AppExceptions {
  const NetworkExceptions([String message = 'Newtork Exception'])
    : super(message: message);
}

class ServerException extends AppExceptions {
  const ServerException([String message = 'server exception occured'])
    : super(message: message);
}

class TimeOuteException extends AppExceptions {
  const TimeOuteException([String message = 'request time out'])
    : super(message: message);
}

class UnauthorizedException extends AppExceptions {
  const UnauthorizedException([String message = 'Unauthorized'])
    : super(message: message);
}

class UnexpectedException extends AppExceptions {
  const UnexpectedException([String message = "Unexpected error occurred"])
      : super(message: message);
}
