import 'dart:async';

import 'package:event_tap/core/theme/app_screen_background.dart';
import 'package:event_tap/core/utils/colors.dart';
import 'package:event_tap/features/followers/data/model/follower_model.dart';
import 'package:event_tap/features/followers/presentation/bloc/followers_bloc.dart';
import 'package:event_tap/features/followers/presentation/bloc/followers_event.dart';
import 'package:event_tap/features/followers/presentation/bloc/followers_state.dart';
import 'package:event_tap/core/widgets/loading_shimmers.dart';
import 'package:event_tap/features/followers/presentation/widgets/follower_grid_item.dart';
import 'package:event_tap/features/home/presentation/widgets/home_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FollowersScreen extends StatefulWidget {
  const FollowersScreen({super.key});

  @override
  State<FollowersScreen> createState() => _FollowersScreenState();
}

class _FollowersScreenState extends State<FollowersScreen> {
  late final ScrollController _scrollController;
  bool _isFetchingMore = false;
  final Set<String> _prefetchedImageUrls = <String>{};

  @override
  void initState() {
    _scrollController = ScrollController()..addListener(_onScroll);
    context.read<FollowersBloc>().add(const FetchPopularFollowers());
    super.initState();
  }

  void _onScroll() {
    if (!_scrollController.hasClients || _isFetchingMore) return;
    final position = _scrollController.position;
    final isNearBottom = position.pixels >= position.maxScrollExtent - 180;
    if (!isNearBottom) return;

    final currentState = context.read<FollowersBloc>().state;
    if (currentState is FollowersSuccess && !currentState.hasReachedMax) {
      _isFetchingMore = true;
      context.read<FollowersBloc>().add(const LoadMorePopularFollowers());
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<FollowersBloc>();
    bloc.add(const RefreshPopularFollowers());
    await bloc.stream
        .firstWhere(
          (state) =>
              state is FollowersSuccess ||
              state is FollowersEmpty ||
              state is FollowersFailure,
        )
        .timeout(const Duration(seconds: 15), onTimeout: () => bloc.state);
  }

  void _precacheFollowersImages(List<FollowerModel> followers) {
    if (!mounted) return;

    for (final follower in followers) {
      final imageUrl = follower.photoLink.trim();
      if (imageUrl.isEmpty || _prefetchedImageUrls.contains(imageUrl)) {
        continue;
      }

      _prefetchedImageUrls.add(imageUrl);
      unawaited(
        precacheImage(NetworkImage(imageUrl), context).catchError((_) {
          _prefetchedImageUrls.remove(imageUrl);
        }),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: homeAppBar('Followers'),
      body: AppScreenBackground.body(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: BlocConsumer<FollowersBloc, FollowersState>(
            listener: (context, state) {
              if (state is FollowersSuccess) {
                _precacheFollowersImages(state.followers);
              }
              if (state is FollowersSuccess ||
                  state is FollowersFailure ||
                  state is FollowersEmpty) {
                _isFetchingMore = false;
              }
            },
            builder: (context, state) {
              if (state is FollowersLoading) {
                return const Center(child: FollowersGridShimmer());
              }
              if (state is FollowersSuccess || state is FollowersLoadingMore) {
                final followers = state is FollowersSuccess
                    ? state.followers
                    : (state as FollowersLoadingMore).followers;
                final isLoadingMore = state is FollowersLoadingMore;

                return RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: Stack(
                    children: [
                      GridView.builder(
                        controller: _scrollController,
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount: followers.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 10,
                          childAspectRatio: 1,
                        ),
                        itemBuilder: (context, index) {
                          final follower = followers[index];
                          return FollowerGridItem(follower: follower);
                        },
                      ),
                      if (isLoadingMore)
                        const Positioned(
                          left: 0,
                          right: 0,
                          bottom: 10,
                          child: FollowersLoadMoreShimmer(),
                        ),
                    ],
                  ),
                );
              }
              if (state is FollowersFailure) {
                return RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.65,
                        child: Center(
                          child: Text(
                            state.message,
                            style: TextStyle(
                              color: AppColors.secondary.withValues(alpha: 0.85),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }
              if (state is FollowersEmpty) {
                return RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.65,
                        child: Center(
                          child: Text(
                            'No followers found\nPull down to refresh',
                            style: TextStyle(
                              color: AppColors.secondary.withValues(alpha: 0.85),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
