import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/features/favorites/domain/repositories/base_favorite_repo.dart';

class ToggleFavoriteUseCase {
  final BaseFavoriteRepo repo;
  ToggleFavoriteUseCase({required this.repo});
  // ignore: empty_constructor_bodies
  Future<Either<Failure, List<int>>> call(List<int> categoryIds) async {
    return await repo.toggleFavorite(categoryIds);
  }
}
