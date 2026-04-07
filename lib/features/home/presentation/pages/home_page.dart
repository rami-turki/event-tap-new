import 'package:event_tap/core/helper/navigator_helper.dart';
import 'package:event_tap/core/theme/app_screen_background.dart';
import 'package:event_tap/core/utils/colors.dart';
import 'package:event_tap/features/home/presentation/bloc/Categories/categories_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/Categories/categories_event.dart';
import 'package:event_tap/features/home/presentation/bloc/Categories/categories_state.dart';
import 'package:event_tap/features/home/presentation/bloc/PrivateEvents/private_events_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/PrivateEvents/private_events_event.dart';
import 'package:event_tap/features/home/presentation/bloc/PrivateEvents/private_events_state.dart';
import 'package:event_tap/features/home/presentation/bloc/PublicEvents/public_events_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/PublicEvents/public_events_event.dart';
import 'package:event_tap/features/home/presentation/bloc/PublicEvents/public_events_state.dart';
import 'package:event_tap/core/widgets/loading_shimmers.dart';
import 'package:event_tap/features/home/presentation/pages/private_events_screen.dart';
import 'package:event_tap/features/home/presentation/pages/public_events_screen.dart';
import 'package:event_tap/features/home/presentation/widgets/cats_list_view.dart';
import 'package:event_tap/features/home/presentation/widgets/main_home_row.dart';
import 'package:event_tap/features/home/presentation/widgets/private_event_item.dart';
import 'package:event_tap/features/home/presentation/widgets/public_event_item.dart';
import 'package:event_tap/features/shell/presentation/main_shell_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

enum _SearchTarget { events, places }

class _HomePageState extends State<HomePage> {
  final TextEditingController searchController = TextEditingController();
  bool isSearch = false;
  _SearchTarget _searchTarget = _SearchTarget.events;

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _submitSearch() {
    final query = searchController.text.trim();
    final textParam = query.isEmpty ? null : query;

    if (_searchTarget == _SearchTarget.events) {
      context.read<PrivateEventsBloc>().add(
        FetchPrivateEvents(page: 1, text: textParam),
      );
      return;
    }

    context.read<PublicEventsBloc>().add(
      FetchPublicEvents(page: 1, text: textParam),
    );
  }

  Widget _buildSearchTypeChip(_SearchTarget target, String label) {
    final isActive = _searchTarget == target;
    return GestureDetector(
      onTap: () {
        setState(() {
          _searchTarget = target;
        });
        _submitSearch();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.deepPink.withValues(alpha: 0.14)
              : Colors.white.withValues(alpha: 0.85),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive
                ? AppColors.deepPink
                : AppColors.deepPink.withValues(alpha: 0.3),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.deepPink.withValues(
                alpha: isActive ? 0.16 : 0.06,
              ),
              blurRadius: isActive ? 12 : 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Text(
          label,
          style: TextStyle(
            color: AppColors.deepPink,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Future<void> _onRefreshHome() async {
    context.read<CategoriesBloc>().add(RefreshCategories());
    context.read<PrivateEventsBloc>().add(RefreshPrivateEvents());
    context.read<PublicEventsBloc>().add(const FetchPublicEvents());
  }

  bool _categoriesRefreshDone(CategoriesState s) =>
      s is CategoriesSuccess || s is CategoriesFailure || s is CategoriesEmpty;

  bool _privateRefreshDone(PrivateEventsState s) =>
      s is PrivateEventsSuccess ||
      s is PrivateEventsFailure ||
      s is PrivateEventsEmpty;

  bool _publicRefreshDone(PublicEventsState s) =>
      s is PublicEventsSuccess ||
      s is PublicEventsFailure ||
      s is PublicEventsEmpty;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final categoriesBloc = context.read<CategoriesBloc>();
      final categoriesState = categoriesBloc.state;
      if (categoriesState is CategoriesInitial ||
          categoriesState is CategoriesFailure) {
        categoriesBloc.add(const FetchCategories());
      }

      final privateEventsBloc = context.read<PrivateEventsBloc>();
      final privateEventsState = privateEventsBloc.state;
      if (privateEventsState is PrivateEventsInitial ||
          privateEventsState is PrivateEventsFailure) {
        privateEventsBloc.add(const FetchPrivateEvents());
      }

      final publicEventsBloc = context.read<PublicEventsBloc>();
      final publicEventsState = publicEventsBloc.state;
      if (publicEventsState is PublicEventsInitial ||
          publicEventsState is PublicEventsFailure) {
        publicEventsBloc.add(const FetchPublicEvents());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: homeAppBar('Home Page'),
      body: SafeArea(
        child: AppScreenBackground.body(
          child: RefreshIndicator(
            onRefresh: _onRefreshHome,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 5,
                  left: 10,
                  right: 10,
                  bottom: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOutCubic,
                      padding: EdgeInsets.only(bottom: isSearch ? 8 : 0),
                      width: double.infinity,
                      decoration: BoxDecoration(color: Colors.transparent),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              //logo
                              isSearch
                                  ? SizedBox.shrink()
                                  : Image.asset(
                                      'assets/images/logo.png',
                                      height: 70,
                                      width: 70,
                                    ),

                              //app name
                              Expanded(
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 220),
                                  child: isSearch
                                      ? Container(
                                          key: const ValueKey('search_box'),
                                          margin: const EdgeInsets.only(
                                            right: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Colors.white,
                                                AppColors.deepPink.withValues(
                                                  alpha: 0.08,
                                                ),
                                              ],
                                            ),
                                            border: Border.all(
                                              color: AppColors.deepPink,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              14,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: AppColors.deepPink
                                                    .withValues(alpha: 0.12),
                                                blurRadius: 12,
                                                offset: const Offset(0, 5),
                                              ),
                                            ],
                                          ),
                                          child: TextField(
                                            controller: searchController,
                                            onChanged: (_) => _submitSearch(),
                                            onSubmitted: (_) => _submitSearch(),
                                            textInputAction:
                                                TextInputAction.search,
                                            style: TextStyle(
                                              color: AppColors.secondary,
                                              fontWeight: FontWeight.w500,
                                            ),
                                            decoration: InputDecoration(
                                              hintText:
                                                  _searchTarget ==
                                                      _SearchTarget.events
                                                  ? 'Search events...'
                                                  : 'Search places...',
                                              hintStyle: TextStyle(
                                                color: AppColors.secondary
                                                    .withValues(alpha: 0.55),
                                              ),
                                              border: InputBorder.none,
                                              contentPadding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 12,
                                                    vertical: 12,
                                                  ),
                                              prefixIcon: Icon(
                                                _searchTarget ==
                                                        _SearchTarget.events
                                                    ? Icons.celebration_rounded
                                                    : Icons.location_on_rounded,
                                                color: AppColors.deepPink,
                                              ),
                                              suffixIcon: IconButton(
                                                onPressed: _submitSearch,
                                                icon: Icon(
                                                  Icons
                                                      .arrow_circle_right_rounded,
                                                  color: AppColors.deepPink,
                                                ),
                                              ),
                                            ),
                                          ),
                                        )
                                      : Text(
                                          'Event Tap',
                                          key: const ValueKey('title_text'),
                                          style: TextStyle(
                                            color: AppColors.deepPink,
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    isSearch = !isSearch;
                                  });
                                },
                                icon: Icon(
                                  isSearch ? Icons.close_rounded : Icons.search,
                                  color: AppColors.deepPink,
                                ),
                              ),
                            ],
                          ),
                          if (isSearch)
                            Padding(
                              padding: const EdgeInsets.only(left: 74, top: 6),
                              child: Row(
                                children: [
                                  _buildSearchTypeChip(
                                    _SearchTarget.events,
                                    'Events',
                                  ),
                                  const SizedBox(width: 8),
                                  _buildSearchTypeChip(
                                    _SearchTarget.places,
                                    'Places',
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                    // cats see all row
                    // on see all naviagate to main page index = 2
                    MainHomeRow(
                      title: 'Categories',
                      onSeeAll: () => NavigatorHelper.pushReplacement(
                        context,
                        MainPage(index: 2),
                      ),
                    ),

                    // cats list view
                    BlocConsumer<CategoriesBloc, CategoriesState>(
                      builder: (context, state) {
                        if (state is CategoriesLoading) {
                          return const CategoriesHorizontalShimmer();
                        }
                        if (state is CategoriesSuccess) {
                          return CatsListView(categories: state.categories);
                        }
                        if (state is CategoriesFailure) {
                          return Center(
                            child: Text(
                              'Error',
                              style: TextStyle(
                                color: AppColors.secondary.withValues(
                                  alpha: 0.85,
                                ),
                              ),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                      listener: (context, state) {},
                    ),
                    // events
                    MainHomeRow(
                      title: 'Events',
                      onSeeAll: () =>
                          NavigatorHelper.push(context, PrivateEventsScreen()),
                    ),

                    // events list view
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: BlocBuilder<PrivateEventsBloc, PrivateEventsState>(
                        builder: (context, state) {
                          if (state is PrivateEventsLoading) {
                            return const PrivateEventsVerticalShimmer();
                          }

                          if (state is PrivateEventsFailure) {
                            return Center(
                              child: Text(
                                'Error',
                                style: TextStyle(
                                  color: AppColors.secondary.withValues(
                                    alpha: 0.85,
                                  ),
                                ),
                              ),
                            );
                          }
                          if (state is PrivateEventsSuccess) {
                            return SizedBox(
                              width: double.infinity,
                              child: ListView.separated(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                scrollDirection: Axis.vertical,
                                separatorBuilder: (context, index) =>
                                    const SizedBox(height: 10),
                                itemCount: state.events.length > 4
                                    ? 4
                                    : state.events.length,
                                itemBuilder: (context, index) {
                                  final event = state.events[index];
                                  return PrivateEventItem(event: event);
                                },
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),

                    // places section
                    MainHomeRow(
                      title: 'Places',
                      onSeeAll: () =>
                          NavigatorHelper.push(context, PublicEventsScreen()),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: BlocBuilder<PublicEventsBloc, PublicEventsState>(
                        builder: (context, state) {
                          if (state is PublicEventsLoading) {
                            return const PlacesHorizontalShimmer();
                          }

                          if (state is PublicEventsFailure) {
                            return Center(
                              child: Text(
                                'Error',
                                style: TextStyle(
                                  color: AppColors.secondary.withValues(
                                    alpha: 0.85,
                                  ),
                                ),
                              ),
                            );
                          }
                          if (state is PublicEventsSuccess) {
                            return SizedBox(
                              height: MediaQuery.of(context).size.height * 0.55,
                              width: double.infinity,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                separatorBuilder: (context, index) =>
                                    const SizedBox(width: 10),
                                itemCount: state.events.length > 4
                                    ? 4
                                    : state.events.length,
                                itemBuilder: (context, index) {
                                  final event = state.events[index];
                                  return PublicEventItem(event: event);
                                },
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
