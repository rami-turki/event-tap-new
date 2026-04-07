import 'package:event_tap/core/utils/colors.dart';
import 'package:event_tap/features/home/presentation/bloc/PublicEvents/public_events_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/PublicEvents/public_events_event.dart';
import 'package:event_tap/features/home/presentation/bloc/PublicEvents/public_events_state.dart';
import 'package:event_tap/features/home/presentation/widgets/public_event_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PublicEventsScreen extends StatefulWidget {
  const PublicEventsScreen({super.key});

  @override
  State<PublicEventsScreen> createState() => _PublicEventsScreenState();
}

class _PublicEventsScreenState extends State<PublicEventsScreen>
    with SingleTickerProviderStateMixin {
  late final ScrollController _scrollController;
  late final AnimationController _loadingController;
  late final TextEditingController _searchController;
  final FocusNode _searchFocusNode = FocusNode();
  bool _isFetchingMore = false;
  bool _searchVisible = true;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    _loadingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
    _searchController = TextEditingController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final bloc = context.read<PublicEventsBloc>();
      final state = bloc.state;
      if (state is PublicEventsInitial || state is PublicEventsFailure) {
        bloc.add(const FetchPublicEvents());
      }
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients || _isFetchingMore) return;

    final position = _scrollController.position;
    final isNearBottom = position.pixels >= position.maxScrollExtent - 220;
    if (!isNearBottom) return;

    final currentState = context.read<PublicEventsBloc>().state;
    if (currentState is PublicEventsSuccess && !currentState.hasReachedMax) {
      _isFetchingMore = true;
      context.read<PublicEventsBloc>().add(const LoadMorePublicEvents());
    }
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<PublicEventsBloc>();
    bloc.add(const RefreshPublicEvents());

    await bloc.stream
        .firstWhere(
          (state) =>
              state is PublicEventsSuccess ||
              state is PublicEventsFailure ||
              state is PublicEventsEmpty,
        )
        .timeout(const Duration(seconds: 20), onTimeout: () => bloc.state);
  }

  void _onSearchChanged(String value) {
    final query = value.trim();
    context.read<PublicEventsBloc>().add(
      FetchPublicEvents(page: 1, text: query.isEmpty ? null : query),
    );
  }

  @override
  void dispose() {
    _searchFocusNode.dispose();
    _searchController.dispose();
    _loadingController.dispose();
    // hello
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  Widget _buildCreativeLoader({String label = 'Finding great places...'}) {
    return Center(
      child: AnimatedBuilder(
        animation: _loadingController,
        builder: (context, _) {
          final t = _loadingController.value;
          final dot1 = t > 0.2 ? 1.0 : 0.35;
          final dot2 = t > 0.5 ? 1.0 : 0.35;
          final dot3 = t > 0.8 ? 1.0 : 0.35;
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: [
                  AppColors.deepPink.withValues(alpha: 0.15),
                  Colors.white,
                ],
              ),
              border: Border.all(
                color: AppColors.deepPink.withValues(alpha: 0.35),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Transform.scale(
                  scale: 0.92 + (t * 0.18),
                  child: Icon(Icons.travel_explore, color: AppColors.deepPink),
                ),
                const SizedBox(width: 10),
                Text(
                  label,
                  style: TextStyle(
                    color: AppColors.deepPink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 6),
                Opacity(
                  opacity: dot1,
                  child: Text('.', style: TextStyle(color: AppColors.deepPink)),
                ),
                Opacity(
                  opacity: dot2,
                  child: Text('.', style: TextStyle(color: AppColors.deepPink)),
                ),
                Opacity(
                  opacity: dot3,
                  child: Text('.', style: TextStyle(color: AppColors.deepPink)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildLoadMoreIndicator() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22, top: 6),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: AppColors.deepPink.withValues(alpha: 0.4),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 18,
                width: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: AppColors.deepPink,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Loading more places...',
                style: TextStyle(
                  color: AppColors.deepPink,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Public Events'),
        centerTitle: true,
        backgroundColor: AppColors.deepPink,
        foregroundColor: Colors.white,
        actions: [
          if (!_searchVisible)
            IconButton(
              tooltip: 'Search places',
              onPressed: () {
                setState(() => _searchVisible = true);
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) _searchFocusNode.requestFocus();
                });
              },
              icon: const Icon(Icons.search),
            ),
        ],
      ),
      body: BlocConsumer<PublicEventsBloc, PublicEventsState>(
        listener: (context, state) {
          if (state is PublicEventsSuccess ||
              state is PublicEventsFailure ||
              state is PublicEventsEmpty) {
            _isFetchingMore = false;
          }
        },
        builder: (context, state) {
          if (state is PublicEventsLoading) {
            return _buildCreativeLoader();
          }

          final events = state is PublicEventsSuccess
              ? state.events
              : state is PublicEventsLoadingMore
              ? state.events
              : null;

          if (events != null) {
            final isLoadingMore = state is PublicEventsLoadingMore;

            return RefreshIndicator(
              onRefresh: _onRefresh,
              child: CustomScrollView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  if (_searchVisible)
                    SliverToBoxAdapter(
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: 1),
                        duration: const Duration(milliseconds: 450),
                        curve: Curves.easeOutCubic,
                        builder: (context, value, child) {
                          return Opacity(
                            opacity: value,
                            child: Transform.translate(
                              offset: Offset(0, 18 * (1 - value)),
                              child: child,
                            ),
                          );
                        },
                        child: Container(
                          width: double.infinity,
                          margin: const EdgeInsets.fromLTRB(12, 10, 12, 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              colors: [
                                AppColors.deepPink.withValues(alpha: 0.15),
                                Colors.white,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            border: Border.all(
                              color: AppColors.deepPink.withValues(alpha: 0.35),
                            ),
                          ),
                          child: TextField(
                            focusNode: _searchFocusNode,
                            controller: _searchController,
                            onChanged: _onSearchChanged,
                            onSubmitted: _onSearchChanged,
                            textInputAction: TextInputAction.search,
                            cursorColor: AppColors.deepPink,
                            style: TextStyle(
                              color: AppColors.secondary,
                              fontWeight: FontWeight.w500,
                            ),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.transparent,
                              hintText: 'Search public places...',
                              hintStyle: TextStyle(
                                color: AppColors.secondary.withValues(
                                  alpha: 0.6,
                                ),
                              ),
                              border: InputBorder.none,
                              prefixIcon: Icon(
                                Icons.search_rounded,
                                color: AppColors.deepPink,
                              ),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  _searchFocusNode.unfocus();
                                  _searchController.clear();
                                  _onSearchChanged('');
                                  setState(() => _searchVisible = false);
                                },
                                icon: Icon(
                                  Icons.close_rounded,
                                  color: AppColors.deepPink.withValues(
                                    alpha: 0.8,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.5,
                          ),
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final event = events[index];
                        final delay = (index * 70).clamp(0, 520);

                        return TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0, end: 1),
                          duration: Duration(milliseconds: 420 + delay),
                          curve: Curves.easeOutBack,
                          builder: (context, value, child) {
                            final safeOpacity = value.clamp(0.0, 1.0);
                            return Opacity(
                              opacity: safeOpacity,
                              child: Transform.translate(
                                offset: Offset(0, 26 * (1 - value)),
                                child: Transform.scale(
                                  scale: 0.96 + (0.04 * value),
                                  child: child,
                                ),
                              ),
                            );
                          },
                          child: PublicEventItem(event: event),
                        );
                      }, childCount: events.length),
                    ),
                  ),
                  if (isLoadingMore)
                    SliverToBoxAdapter(child: _buildLoadMoreIndicator()),
                ],
              ),
            );
          }

          if (state is PublicEventsFailure) {
            return RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.65,
                    child: Center(
                      child: Text(
                        'Error',
                        style: TextStyle(
                          color: AppColors.secondary.withValues(alpha: 0.85),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          if (state is PublicEventsEmpty) {
            return RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.65,
                    child: Center(
                      child: Text(
                        'No places found\nPull down to refresh',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.secondary.withValues(alpha: 0.85),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _onRefresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.65,
                  child: const Center(child: CircularProgressIndicator()),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
