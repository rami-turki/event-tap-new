import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';

abstract class BaseFavoriteRepo {
  Future<Either<Failure, List<int>>> toggleFavorite(List<int> categoryIds);
}
