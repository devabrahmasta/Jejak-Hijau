



class AppException implements Exception {
  const AppException({
    required this.message,
    this.code,
    this.stackTrace,
  });

  final String message;
  final String? code;
  final StackTrace? stackTrace;

  @override
  String toString() => 'AppException(code: $code, message: $message)';
}


class NetworkException extends AppException {
  const NetworkException({
    required super.message,
    super.code,
    super.stackTrace,
  });
}


class ServerException extends AppException {
  const ServerException({
    required super.message,
    required this.statusCode,
    super.code,
    super.stackTrace,
  });

  final int statusCode;
}


class AuthException extends AppException {
  const AuthException({
    required super.message,
    super.code,
    super.stackTrace,
  });
}


class ParseException extends AppException {
  const ParseException({
    required super.message,
    super.code,
    super.stackTrace,
  });
}


class StorageException extends AppException {
  const StorageException({
    required super.message,
    super.code,
    super.stackTrace,
  });
}
