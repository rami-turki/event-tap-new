import 'package:event_tap/core/theme/app_screen_background.dart';
import 'package:event_tap/core/utils/colors.dart';
import 'package:event_tap/features/home/presentation/bloc/Categories/categories_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/Categories/categories_event.dart';
import 'package:event_tap/features/home/presentation/bloc/Categories/categories_state.dart';
import 'package:event_tap/core/widgets/loading_shimmers.dart';
import 'package:event_tap/features/home/presentation/pages/private_events_screen.dart';
import 'package:event_tap/features/home/presentation/widgets/cats_container.dart';
import 'package:event_tap/features/home/presentation/widgets/home_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final bloc = context.read<CategoriesBloc>();
      final s = bloc.state;
      if (s is CategoriesInitial || s is CategoriesFailure) {
        bloc.add(const FetchCategories());
      }
    });
  }

  Future<void> _onRefreshCategories() async {
    final bloc = context.read<CategoriesBloc>();
    bloc.add(const RefreshCategories());
    await bloc.stream.firstWhere((s) => s is! CategoriesLoading);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: homeAppBar('Categories'),
      body: AppScreenBackground.body(
        child: BlocBuilder<CategoriesBloc, CategoriesState>(
          builder: (context, state) {
            if (state is CategoriesLoading) {
              return const CategoriesGridShimmer();
            }
            if (state is CategoriesFailure) {
              return Center(
                child: Text(
                  state.message,
                  style: TextStyle(
                    color: AppColors.secondary.withValues(alpha: 0.85),
                  ),
                  textAlign: TextAlign.center,
                ),
              );
            }
            if (state is CategoriesSuccess) {
              final list = state.categories;
              return RefreshIndicator(
                onRefresh: _onRefreshCategories,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: GridView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: list.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 1.5,
                        ),
                    itemBuilder: (context, index) {
                      final cat = list[index];
                      return CatsContainer(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PrivateEventsScreen(categoryId: cat.id),
                          ),
                        ),
                        isFavorite: cat.isFavorite,
                        catsScreen: true,
                        id: cat.id,
                        image: cat.thumb_img ?? '',
                        catName: cat.name ?? '',
                      );
                    },
                  ),
                ),
              );
            }
            if (state is CategoriesEmpty) {
              return RefreshIndicator(
                onRefresh: _onRefreshCategories,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    const SizedBox(height: 120),
                    Center(
                      child: Text(
                        'No categories',
                        style: TextStyle(
                          color: AppColors.secondary.withValues(alpha: 0.85),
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
    );
  }
}
