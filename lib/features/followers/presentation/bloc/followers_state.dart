import 'package:equatable/equatable.dart';
import 'package:event_tap/features/followers/data/model/follower_model.dart';

sealed class FollowersState extends Equatable {
  const FollowersState();

  @override
  List<Object?> get props => [];
}

final class FollowersInitial extends FollowersState {
  const FollowersInitial();
}

final class FollowersLoading extends FollowersState {
  const FollowersLoading();
}

final class FollowersLoadingMore extends FollowersState {
  const FollowersLoadingMore(this.followers);

  final List<FollowerModel> followers;

  @override
  List<Object?> get props => [followers];
}

final class FollowersSuccess extends FollowersState {
  const FollowersSuccess({
    required this.followers,
    required this.hasReachedMax,
    required this.currentPage,
  });

  final List<FollowerModel> followers;
  final bool hasReachedMax;
  final int currentPage;

  @override
  List<Object?> get props => [followers, hasReachedMax, currentPage];

  FollowersSuccess copyWith({
    List<FollowerModel>? followers,
    bool? hasReachedMax,
    int? currentPage,
  }) {
    return FollowersSuccess(
      followers: followers ?? this.followers,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

final class FollowersFailure extends FollowersState {
  const FollowersFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class FollowersEmpty extends FollowersState {
  const FollowersEmpty();
}
