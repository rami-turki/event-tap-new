import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/features/favorites/data/datasoruces/remote_favotie_data_source.dart';
import 'package:event_tap/features/favorites/domain/repositories/base_favorite_repo.dart';

class FavoriteRepositoriesImpl implements BaseFavoriteRepo {
  final RemoteFavotieDataSource remoteFavotieDataSource;
  FavoriteRepositoriesImpl({required this.remoteFavotieDataSource});
  @override
  Future<Either<Failure, List<int>>> toggleFavorite(
    List<int> categoryIds,
  ) async {
    try {
      final result = await remoteFavotieDataSource.toggleFavorite(categoryIds);
      return Right(result);
    } catch (e) {
      return Left(failureFromException(e));
    }
  }
}
