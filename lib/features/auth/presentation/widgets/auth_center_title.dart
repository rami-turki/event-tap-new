import 'package:event_tap/core/utils/colors.dart';
import 'package:flutter/material.dart';

class AuthCenterTitle extends StatelessWidget {
  final String title;

  const AuthCenterTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.deepPink,
      ),
    );
  }
}
