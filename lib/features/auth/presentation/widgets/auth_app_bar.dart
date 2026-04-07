import 'package:flutter/material.dart';
import 'package:event_tap/core/utils/colors.dart';

PreferredSizeWidget authAppBar({required String title}) {
  return AppBar(
    toolbarHeight: 74,
    elevation: 0,
    scrolledUnderElevation: 0,
    backgroundColor: AppColors.lightWhite,
    surfaceTintColor: AppColors.lightWhite,
    centerTitle: true,
    automaticallyImplyLeading: false,
    leadingWidth: 72,
    leading: Builder(
      builder: (context) {
        if (!Navigator.of(context).canPop()) {
          return const SizedBox.shrink();
        }
        return Padding(
          padding: const EdgeInsetsDirectional.only(start: 14),
          child: Material(
            color: Colors.white.withValues(alpha: 0.92),
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => Navigator.of(context).pop(),
              child: const Padding(
                padding: EdgeInsets.all(10),
                child: Icon(Icons.arrow_back_rounded, size: 20),
              ),
            ),
          ),
        );
      },
    ),
    title: Text(
      title,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
        color: AppColors.lightWhite,
      ),
    ),
    flexibleSpace: DecoratedBox(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.deepPink, AppColors.rosePink],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepPink.withValues(alpha: 0.26),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
    ),
  );
}
