import 'dart:io';
import 'dart:typed_data';

import 'package:event_tap/core/cache/cache_helper.dart';
import 'package:event_tap/features/followers/data/model/follower_model.dart';

class LocalPopularFollower {
  final CacheHelper cacheHelper;
  LocalPopularFollower({required this.cacheHelper});
  Future<List<FollowerModel>> getPopularFollowers({required int page}) async {
    return await cacheHelper.getFollowers();
  }

  Future<void> savePopularFollowers(List<FollowerModel> followers) async {
    await cacheHelper.saveFollowers(followers);
  }

  Future<void> cacheFollowersImages(List<FollowerModel> followers) async {
    final client = HttpClient();
    try {
      for (final follower in followers) {
        final imageUrl = follower.photoLink.trim();
        if (imageUrl.isEmpty || cacheHelper.hasFollowerImage(imageUrl)) {
          continue;
        }

        try {
          final request = await client.getUrl(Uri.parse(imageUrl));
          final response = await request.close();
          if (response.statusCode != HttpStatus.ok) continue;

          final bytesBuilder = BytesBuilder(copy: false);
          await for (final chunk in response) {
            bytesBuilder.add(chunk);
          }
          final bytes = bytesBuilder.takeBytes();
          if (bytes.isNotEmpty) {
            await cacheHelper.saveFollowerImageBytes(url: imageUrl, bytes: bytes);
          }
        } catch (_) {
          // Ignore image cache failures and keep regular flow working.
        }
      }
    } finally {
      client.close(force: true);
    }
  }
}
