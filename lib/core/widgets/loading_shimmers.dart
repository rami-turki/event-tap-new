import 'package:event_tap/core/utils/colors.dart';
import 'package:event_tap/core/widgets/app_shimmer.dart';
import 'package:flutter/material.dart';

class _Skel extends StatelessWidget {
  const _Skel({
    required this.width,
    required this.height,
    this.borderRadius,
  });

  final double width;
  final double height;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: borderRadius ?? BorderRadius.circular(8),
      ),
    );
  }
}

/// Matches [CatsListView] / [CatsCard]: horizontal row, height 120, cards 100×85, radius 20.
class CategoriesHorizontalShimmer extends StatelessWidget {
  const CategoriesHorizontalShimmer({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: AppShimmer(
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: itemCount,
          separatorBuilder: (_, __) => const SizedBox(width: 10),
          itemBuilder: (_, __) => const _Skel(
            width: 100,
            height: 85,
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
      ),
    );
  }
}

/// Matches [EventCard] on home: vertical list of cards (image ~150, text block).
class PrivateEventsVerticalShimmer extends StatelessWidget {
  const PrivateEventsVerticalShimmer({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cw = constraints.maxWidth;
        return AppShimmer(
          child: Column(
            children: List.generate(itemCount, (i) {
              return Padding(
                padding: EdgeInsets.only(bottom: i == itemCount - 1 ? 0 : 10),
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Skel(width: cw, height: 150, borderRadius: BorderRadius.zero),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _Skel(width: cw * 0.55, height: 18, borderRadius: BorderRadius.circular(6)),
                            const SizedBox(height: 10),
                            _Skel(width: cw * 0.4, height: 14, borderRadius: BorderRadius.circular(4)),
                            const SizedBox(height: 8),
                            _Skel(width: cw * 0.35, height: 14, borderRadius: BorderRadius.circular(4)),
                            const SizedBox(height: 8),
                            _Skel(width: cw * 0.9, height: 12, borderRadius: BorderRadius.circular(4)),
                            const SizedBox(height: 6),
                            _Skel(width: cw * 0.65, height: 12, borderRadius: BorderRadius.circular(4)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}

/// Matches [PublicEventItem] / [PlacesCard]: horizontal list, parent height 360, card width ~60% screen.
class PlacesHorizontalShimmer extends StatelessWidget {
  const PlacesHorizontalShimmer({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.sizeOf(context).width;
    final cardW = screenW * 0.6;
    return SizedBox(
      height: 360,
      child: AppShimmer(
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: itemCount,
          separatorBuilder: (_, __) => const SizedBox(width: 10),
          itemBuilder: (_, __) {
            return SizedBox(
              width: cardW,
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Skel(
                      width: cardW,
                      height: 150,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _Skel(width: cardW * 0.85, height: 16, borderRadius: BorderRadius.circular(6)),
                          const SizedBox(height: 8),
                          _Skel(width: cardW * 0.5, height: 12, borderRadius: BorderRadius.circular(4)),
                          const SizedBox(height: 8),
                          _Skel(width: cardW * 0.55, height: 12, borderRadius: BorderRadius.circular(4)),
                          const SizedBox(height: 10),
                          _Skel(width: cardW * 0.35, height: 12, borderRadius: BorderRadius.circular(4)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Matches [FollowersScreen] grid: 2 columns, aspect 1, [FollowerGridItem]-like blocks.
class FollowersGridShimmer extends StatelessWidget {
  const FollowersGridShimmer({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: itemCount,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 10,
          childAspectRatio: 1,
        ),
        itemBuilder: (_, __) {
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.lightPink.withValues(alpha: 0.6),
                  Colors.white,
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 92,
                  width: 92,
                  child: Center(
                    child: _Skel(
                      width: 80,
                      height: 80,
                      borderRadius: BorderRadius.all(Radius.circular(40)),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const _Skel(width: 110, height: 14, borderRadius: BorderRadius.all(Radius.circular(4))),
                const SizedBox(height: 6),
                const _Skel(width: 72, height: 12, borderRadius: BorderRadius.all(Radius.circular(4))),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Small bottom indicator for pagination (replaces circular load-more).
class FollowersLoadMoreShimmer extends StatelessWidget {
  const FollowersLoadMoreShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(20),
        ),
        child: AppShimmer(
          child: const _Skel(
            width: 88,
            height: 10,
            borderRadius: BorderRadius.all(Radius.circular(5)),
          ),
        ),
      ),
    );
  }
}

/// Matches [CategoriesScreen] / [FavoriteScreen] grid: 2 columns, [CatsContainer]-like tiles.
class CategoriesGridShimmer extends StatelessWidget {
  const CategoriesGridShimmer({
    super.key,
    this.itemCount = 6,
    this.childAspectRatio = 1.5,
    this.padding = const EdgeInsets.all(10),
    this.mainAxisSpacing = 10,
    this.crossAxisSpacing = 10,
  });

  final int itemCount;
  final double childAspectRatio;
  final EdgeInsets padding;
  final double mainAxisSpacing;
  final double crossAxisSpacing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: AppShimmer(
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: itemCount,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: mainAxisSpacing,
            crossAxisSpacing: crossAxisSpacing,
            childAspectRatio: childAspectRatio,
          ),
          itemBuilder: (context, _) {
            return LayoutBuilder(
              builder: (context, c) {
                return _Skel(
                  width: c.maxWidth,
                  height: c.maxHeight,
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

/// Matches notification list tiles: rounded card, circle leading, title + subtitle lines.
class NotificationsListShimmer extends StatelessWidget {
  const NotificationsListShimmer({super.key, this.itemCount = 8});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        itemCount: itemCount,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, __) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: AppColors.lightPink.withValues(alpha: 0.45),
              border: Border.all(
                color: Colors.red.withValues(alpha: 0.12),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _Skel(
                  width: 42,
                  height: 42,
                  borderRadius: BorderRadius.all(Radius.circular(21)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Skel(
                        width: double.infinity,
                        height: 14,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      const SizedBox(height: 8),
                      _Skel(
                        width: MediaQuery.sizeOf(context).width * 0.45,
                        height: 14,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      const SizedBox(height: 10),
                      const _Skel(
                        width: 72,
                        height: 11,
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
