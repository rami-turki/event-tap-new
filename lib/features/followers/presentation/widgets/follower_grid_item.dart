import 'dart:typed_data';

import 'package:event_tap/core/cache/cache_helper.dart';
import 'package:event_tap/core/widgets/app_shimmer.dart';
import 'package:event_tap/core/di/injection_container.dart';
import 'package:event_tap/core/utils/colors.dart';
import 'package:event_tap/features/followers/data/model/follower_model.dart';
import 'package:flutter/material.dart';
import 'package:octo_image/octo_image.dart';

class FollowerGridItem extends StatelessWidget {
  const FollowerGridItem({super.key, required this.follower});

  final FollowerModel follower;

  bool get _isFollowing => follower.isFollowed == 1;

  @override
  Widget build(BuildContext context) {
    final cachedImageBytes = sl<CacheHelper>().getFollowerImageBytes(
      follower.photoLink,
    );
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.lightPink, Colors.white],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 92,
            width: 92,
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 88,
                  width: 88,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.secondary.withValues(alpha: 0.25),
                        AppColors.deepPink.withValues(alpha: 0.2),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.secondary.withValues(alpha: 0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 80,
                  width: 80,
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: ClipOval(
                    child: _FollowerAvatarImage(
                      imageUrl: follower.photoLink,
                      cachedImageBytes: cachedImageBytes,
                    ),
                  ),
                ),
                if (_isFollowing)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      height: 24,
                      width: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.darkGreen,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.check,
                        size: 13,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            follower.name,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'followers: ${(follower.followsCount ?? 0)}',
            style: const TextStyle(
              color: AppColors.darkGray,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 7),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            width: MediaQuery.of(context).size.width * 0.3,
            decoration: BoxDecoration(
              color: _isFollowing ? AppColors.darkGreen : AppColors.deepPink,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                _isFollowing ? 'Following' : 'Follow',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FollowerAvatarImage extends StatelessWidget {
  const _FollowerAvatarImage({
    required this.imageUrl,
    required this.cachedImageBytes,
  });

  final String imageUrl;
  final Uint8List? cachedImageBytes;

  @override
  Widget build(BuildContext context) {
    if (cachedImageBytes != null) {
      return Image.memory(
        cachedImageBytes!,
        fit: BoxFit.cover,
        gaplessPlayback: true,
      );
    }

    return OctoImage(
      image: NetworkImage(imageUrl),
      fit: BoxFit.cover,
      placeholderBuilder: (context) => AppShimmer(
        child: ClipOval(
          child: Container(
            width: 80,
            height: 80,
            color: Colors.white,
          ),
        ),
      ),
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: AppColors.lightGray,
          alignment: Alignment.center,
          child: const Icon(
            Icons.person_rounded,
            size: 32,
            color: AppColors.darkGray,
          ),
        );
      },
    );
  }
}
