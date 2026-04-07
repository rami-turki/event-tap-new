import 'package:event_tap/core/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// App-wide shimmer wrapper; children should use solid fills (e.g. [Colors.white])
/// so the highlight animates correctly.
class AppShimmer extends StatelessWidget {
  const AppShimmer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.lightGray.withValues(alpha: 0.55),
      highlightColor: AppColors.white.withValues(alpha: 0.95),
      period: const Duration(milliseconds: 1200),
      child: child,
    );
  }
}
