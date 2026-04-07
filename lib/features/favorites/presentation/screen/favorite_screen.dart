import 'package:event_tap/core/theme/app_screen_background.dart';
import 'package:event_tap/core/utils/colors.dart';
import 'package:event_tap/core/widgets/loading_shimmers.dart';
import 'package:event_tap/features/home/presentation/bloc/Categories/categories_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/Categories/categories_event.dart';
import 'package:event_tap/features/home/presentation/bloc/Categories/categories_state.dart';
import 'package:event_tap/features/home/presentation/widgets/cats_container.dart';
import 'package:event_tap/features/home/presentation/widgets/home_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CategoriesBloc>().add(RefreshCategories());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: homeAppBar('Favorites'),
      body: AppScreenBackground.body(
        child: BlocBuilder<CategoriesBloc, CategoriesState>(
          builder: (context, state) {
            if (state is CategoriesLoading) {
              return const CategoriesGridShimmer(
                childAspectRatio: 1.45,
                padding: EdgeInsets.all(12),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              );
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
            if (state is CategoriesEmpty) {
              return Center(
                child: Text(
                  'No categories',
                  style: TextStyle(
                    color: AppColors.secondary.withValues(alpha: 0.85),
                  ),
                ),
              );
            }
            if (state is CategoriesSuccess) {
              final categories = state.categories;
              final favorites = categories.where((c) => c.isFavorite).toList();

              if (favorites.isEmpty) {
                return Center(
                  child: Text(
                    'No favorite categories yet',
                    style: TextStyle(
                      color: AppColors.secondary.withValues(alpha: 0.85),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                );
              }

              return Padding(
                padding: const EdgeInsets.all(12),
                child: GridView.builder(
                  itemCount: favorites.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.45,
                  ),
                  itemBuilder: (context, index) {
                    final cat = favorites[index];
                    return CatsContainer(
                      onTap: () {},
                      catsScreen: false,
                      isFavorite: cat.isFavorite,
                      id: cat.id,
                      image: cat.thumb_img ?? '',
                      catName: cat.name ?? '',
                    );
                  },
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
