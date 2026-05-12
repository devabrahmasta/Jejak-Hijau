




sealed class Failure {
  const Failure({required this.message, this.code});

  final String message;
  final String? code;
}


class NetworkFailure extends Failure {
  const NetworkFailure({required super.message, super.code});
}


class ServerFailure extends Failure {
  const ServerFailure({
    required super.message,
    required this.statusCode,
    super.code,
  });

  final int statusCode;
}


class AuthFailure extends Failure {
  const AuthFailure({required super.message, super.code});
}


class ParseFailure extends Failure {
  const ParseFailure({required super.message, super.code});
}


class StorageFailure extends Failure {
  const StorageFailure({required super.message, super.code});
}


class UnknownFailure extends Failure {
  const UnknownFailure({required super.message, super.code});
}
