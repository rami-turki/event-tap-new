import 'package:event_tap/core/utils/colors.dart';
import 'package:flutter/material.dart';

/// Shared scaffold body background for home, categories, favorites, followers,
/// and notifications so loading shimmers match loaded content.
class AppScreenBackground {
  AppScreenBackground._();

  static BoxDecoration get contentGradient => BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColors.lightPink.withValues(alpha: 0.35),
        Colors.white,
        AppColors.hotPink.withValues(alpha: 0.08),
      ],
      stops: const [0.0, 0.45, 1.0],
    ),
  );

  static Widget body({required Widget child}) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: contentGradient,
      child: child,
    );
  }
}
