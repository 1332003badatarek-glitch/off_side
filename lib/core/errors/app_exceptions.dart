// ignore_for_file: public_member_api_docs, sort_constructors_first
abstract class ApiExceptions implements Exception {
  final String message;
  const ApiExceptions({required this.message});

  @override
  String toString() => message;
}

class NetworkExceptions extends ApiExceptions {
  const NetworkExceptions([String message = 'Newtork Exception'])
    : super(message: message);
}

class ServerException extends ApiExceptions {
  const ServerException([String message = 'server exception occured'])
    : super(message: message);
}

class TimeOuteException extends ApiExceptions {
  const TimeOuteException([String message = 'request time out'])
    : super(message: message);
}

class UnauthorizedException extends ApiExceptions {
  const UnauthorizedException([String message = 'Unauthorized'])
    : super(message: message);
}

class UnexpectedException extends ApiExceptions {
  const UnexpectedException([String message = "Unexpected error occurred"])
    : super(message: message);
}
