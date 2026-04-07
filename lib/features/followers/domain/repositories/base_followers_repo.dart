import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/features/followers/data/model/follower_model.dart';

abstract class BaseFollowersRepo {
  Future<Either<Failure, List<FollowerModel>>> getPopularFollowers({
    required int page,
  });

  // refresh popular followers
  Future<Either<Failure, List<FollowerModel>>> refreshPopularFollowers({
    required int page,
  });
}
