import 'package:equatable/equatable.dart';

sealed class FollowersEvent extends Equatable {
  const FollowersEvent();

  @override
  List<Object?> get props => [];
}

final class FetchPopularFollowers extends FollowersEvent {
  const FetchPopularFollowers({this.page = 1});

  final int page;

  @override
  List<Object?> get props => [page];
}

final class LoadMorePopularFollowers extends FollowersEvent {
  const LoadMorePopularFollowers();
}

final class RefreshPopularFollowers extends FollowersEvent {
  const RefreshPopularFollowers();
}
