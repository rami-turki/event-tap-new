import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';

/// `Right` = success, `Left` = [Failure]. Use in repositories / use cases.
typedef Result<T> = Either<Failure, T>;

/// Runs [run], maps any thrown error with [failureFromException].
Future<Result<T>> runGuarded<T>(Future<T> Function() run) async {
  try {
    return Right(await run());
  } on Object catch (e) {
    return Left(failureFromException(e));
  }
}
