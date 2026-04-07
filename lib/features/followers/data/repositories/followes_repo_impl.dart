import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/features/followers/data/datasoruce/local_popular_follower.dart';
import 'package:event_tap/features/followers/data/datasoruce/remote_popular_followers.dart';
import 'package:event_tap/features/followers/data/model/follower_model.dart';
import 'package:event_tap/features/followers/domain/repositories/base_followers_repo.dart';

class FollowesRepoImpl implements BaseFollowersRepo {
  final RemotePopularFollowers remotePopularFollowers;
  final LocalPopularFollower localPopularFollower;
  FollowesRepoImpl({
    required this.remotePopularFollowers,
    required this.localPopularFollower,
  });
  @override
  Future<Either<Failure, List<FollowerModel>>> getPopularFollowers({
    required int page,
  }) async {
    try {
      // Local cache only stores the first page; pagination must always hit the API.
      if (page == 1) {
        final localFollowers = await localPopularFollower.getPopularFollowers(
          page: page,
        );
        if (localFollowers.isNotEmpty) {
          return right(localFollowers);
        }
      }
      final remoteFollowers = await remotePopularFollowers.getPopularFollowers(
        page: page,
      );
      if (page == 1) {
        await localPopularFollower.savePopularFollowers(remoteFollowers);
        await localPopularFollower.cacheFollowersImages(remoteFollowers);
      }
      return right(remoteFollowers);
    } catch (e) {
      return Left(failureFromException(e));
    }
  }

  @override
  Future<Either<Failure, List<FollowerModel>>> refreshPopularFollowers({
    required int page,
  }) async {
    try {
      final result = await remotePopularFollowers.getPopularFollowers(
        page: page,
      );
      await localPopularFollower.savePopularFollowers(result);
      await localPopularFollower.cacheFollowersImages(result);
      return right(result);
      // save to local
    } catch (e) {
      return Left(failureFromException(e));
    }
  }
}
