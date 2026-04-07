import 'package:event_tap/core/exceptions/exceptions.dart';

/// User-facing or presentation-layer error (immutable, safe to show `.message`).
sealed class Failure {
  const Failure(this.message);
  final String message;
}

/// HTTP / API errors (includes parsed server messages).
final class ServerFailure extends Failure {
  const ServerFailure(super.message, {this.statusCode});
  final int? statusCode;
}

/// Timeouts, offline, DNS, no connection, etc.
final class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

/// Local cache / persistence issues.
final class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

/// Anything that does not fit the types above.
final class UnknownFailure extends Failure {
  const UnknownFailure(super.message);
}

/// Maps domain [Exceptions] and unexpected errors to [Failure].
Failure failureFromException(Object error) {
  if (error is Failure) return error;
  return switch (error) {
    ServerException(:final message, :final statusCode) => ServerFailure(
      message,
      statusCode: statusCode,
    ),
    EmptyCacheException(:final message) => CacheFailure(message),
    OfflineException(:final message) => NetworkFailure(message),
    _ => UnknownFailure(_fallbackMessage(error)),
  };
}

String _fallbackMessage(Object error) {
  final raw = error.toString().trim();
  if (raw.isEmpty) return 'An unexpected error occurred.';

  // TypeError and many runtime issues are `Error`, not `Exception`.
  const exceptionPrefix = 'Exception: ';
  if (raw.startsWith(exceptionPrefix)) {
    return raw.substring(exceptionPrefix.length).trim();
  }
  const formatPrefix = 'FormatException: ';
  if (raw.startsWith(formatPrefix)) {
    return raw.substring(formatPrefix.length).trim();
  }
  return raw;
}
