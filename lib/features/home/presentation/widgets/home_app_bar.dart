import 'package:event_tap/core/utils/colors.dart';
import 'package:flutter/material.dart';

PreferredSizeWidget homeAppBar(String title) {
  return AppBar(
    title: Text(title),
    centerTitle: true,
    backgroundColor: AppColors.deepPink,
    foregroundColor: Colors.white,
  );
}
