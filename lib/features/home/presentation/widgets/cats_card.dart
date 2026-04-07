import 'dart:ui';

import 'package:event_tap/core/cache/cache_helper.dart';
import 'package:event_tap/core/di/injection_container.dart';
import 'package:event_tap/core/utils/colors.dart';
import 'package:flutter/material.dart';

class CatsCard extends StatelessWidget {
  final VoidCallback onTap;
  final String title;
  final String image;
  const CatsCard({
    super.key,
    required this.image,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cachedBytes = sl<CacheHelper>().getImageBytes(image);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 85,
        width: 100,
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,

          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          children: [
            // image logo from assets
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              clipBehavior: Clip.hardEdge,
              child: cachedBytes != null
                  ? Image.memory(
                      cachedBytes,
                      fit: BoxFit.cover,
                      height: double.infinity,
                      gaplessPlayback: true,
                    )
                  : Image.network(
                      image,
                      fit: BoxFit.cover,
                      height: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(color: AppColors.lightGray);
                      },
                    ),
            ),
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 0, sigmaY: 0),
                  child: Container(color: Colors.black.withValues(alpha: 0.35)),
                ),
              ),
            ),
            // cat name in the middle of the photo
            Center(
              child: Text(
                title,
                maxLines: 1,
                textAlign: TextAlign.center,
                style: TextStyle(
                  overflow: TextOverflow.ellipsis,
                  color: AppColors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      color: Colors.black54,
                      blurRadius: 4,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
