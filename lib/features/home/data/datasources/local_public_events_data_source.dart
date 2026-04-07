import 'dart:io';
import 'dart:typed_data';

import 'package:event_tap/core/cache/cache_helper.dart';
import 'package:event_tap/features/home/data/models/event/public_events_page_result.dart';

class LocalPublicEventsDataSource {
  LocalPublicEventsDataSource({required this.cacheHelper});

  final CacheHelper cacheHelper;

  Future<void> savePublicEventsPage(PublicEventsPageResult pageResult) async {
    await cacheHelper.savePublicEventsPage(pageResult);
  }

  Future<PublicEventsPageResult?> getPublicEventsPage() async {
    return cacheHelper.getPublicEventsPage();
  }

  Future<void> cachePublicEventsImages(PublicEventsPageResult pageResult) async {
    final client = HttpClient();
    try {
      for (final event in pageResult.events) {
        for (final rawUrl in event.sliderImgs) {
          final imageUrl = rawUrl.trim();
          if (imageUrl.isEmpty || cacheHelper.hasImage(imageUrl)) {
            continue;
          }
          try {
            final request = await client.getUrl(Uri.parse(imageUrl));
            final response = await request.close();
            if (response.statusCode != HttpStatus.ok) continue;

            final builder = BytesBuilder(copy: false);
            await for (final chunk in response) {
              builder.add(chunk);
            }
            final bytes = builder.takeBytes();
            if (bytes.isNotEmpty) {
              await cacheHelper.saveImageBytes(url: imageUrl, bytes: bytes);
            }
          } catch (_) {
            // Ignore image cache failures to avoid breaking UI/data flow.
          }
        }
      }
    } finally {
      client.close(force: true);
    }
  }
}
