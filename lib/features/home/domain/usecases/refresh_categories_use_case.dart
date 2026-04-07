import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/features/home/data/models/categories/categories_model.dart';
import 'package:event_tap/features/home/domain/repositories/base_home_repo.dart';

class RefreshCategoriesUseCase {
  final BaseHomeRepo repo;
  RefreshCategoriesUseCase({required this.repo});
  Future<Either<Failure, List<CategoriesModel>>> call() async {
    return await repo.refreshCategories();
  }
}
