import 'dart:io';
import 'dart:typed_data';

import 'package:event_tap/core/cache/cache_helper.dart';
import 'package:event_tap/features/home/data/models/event/private_events_page_result.dart';

class LocalPrivateEventDataSource {
  LocalPrivateEventDataSource({required this.cacheHelper});

  final CacheHelper cacheHelper;

  Future<void> savePrivateEventsPage({
    int? categoryId,
    required int page,
    String? text,
    int? cityId,
    String? from,
    String? to,
    String? longitude,
    String? latitude,
    required PrivateEventsPageResult pageResult,
  }) async {
    await cacheHelper.savePrivateEventsPage(
      categoryId: categoryId,
      page: page,
      text: text,
      cityId: cityId,
      from: from,
      to: to,
      longitude: longitude,
      latitude: latitude,
      pageResult: pageResult,
    );
  }

  Future<PrivateEventsPageResult?> getPrivateEventsPage({
    int? categoryId,
    required int page,
    String? text,
    int? cityId,
    String? from,
    String? to,
    String? longitude,
    String? latitude,
  }) async {
    return cacheHelper.getPrivateEventsPage(
      categoryId: categoryId,
      page: page,
      text: text,
      cityId: cityId,
      from: from,
      to: to,
      longitude: longitude,
      latitude: latitude,
    );
  }

  Future<void> cachePrivateEventsImages(
    PrivateEventsPageResult pageResult,
  ) async {
    final client = HttpClient();
    try {
      for (final event in pageResult.events) {
        for (final rawUrl in event.sliderImgs) {
          final imageUrl = rawUrl.trim();
          if (imageUrl.isEmpty || cacheHelper.hasPrivateEventImage(imageUrl)) {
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
              await cacheHelper.savePrivateEventImageBytes(
                url: imageUrl,
                bytes: bytes,
              );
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
