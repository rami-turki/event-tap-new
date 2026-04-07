import 'package:event_tap/core/utils/colors.dart';
import 'package:flutter/material.dart';

class MainHomeRow extends StatelessWidget {
  final VoidCallback? onSeeAll;
  final String title;
  const MainHomeRow({super.key, required this.title, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 17,
              color: AppColors.deepPink,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextButton(
            onPressed: onSeeAll,
            child: Text('See all', style: TextStyle(color: AppColors.deepPink)),
          ),
        ],
      ),
    );
  }
}
