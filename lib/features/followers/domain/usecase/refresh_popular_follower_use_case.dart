import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/features/followers/data/model/follower_model.dart';
import 'package:event_tap/features/followers/domain/repositories/base_followers_repo.dart';

class RefreshPopularFollowerUseCase {
  final BaseFollowersRepo repo;
  RefreshPopularFollowerUseCase({required this.repo});
  Future<Either<Failure, List<FollowerModel>>> call({required int page}) async {
    return await repo.refreshPopularFollowers(page: page);
  }
}
