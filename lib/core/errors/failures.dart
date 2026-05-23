/// Base class for all failures in the application.
abstract class Failure {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});

  @override
  String toString() => '$runtimeType: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Represent API or Server communication errors.
class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.code});
}

/// Represent Local Database or secure cache errors.
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

/// Represent network connection issues.
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

/// Represent user-side form or payload validation errors.
class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}
