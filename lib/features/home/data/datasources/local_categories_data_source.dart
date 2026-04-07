import 'dart:io';
import 'dart:typed_data';

import 'package:event_tap/core/cache/cache_helper.dart';
import 'package:event_tap/features/home/data/models/categories/categories_model.dart';

class LocalCategoriesDataSource {
  final CacheHelper cacheHelper;

  LocalCategoriesDataSource({required this.cacheHelper});

  Future<List<CategoriesModel>> getCategories() async {
    return await cacheHelper.getCategories();
  }

  Future<void> saveCategories(List<CategoriesModel> categories) async {
    await cacheHelper.saveCategories(categories);
  }

  Future<void> cacheCategoryImages(List<CategoriesModel> categories) async {
    final client = HttpClient();
    try {
      for (final category in categories) {
        final urls = [category.thumb_img, category.icon_img];
        for (final rawUrl in urls) {
          final imageUrl = (rawUrl ?? '').trim();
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
            // Ignore image-cache failures and keep categories flow resilient.
          }
        }
      }
    } finally {
      client.close(force: true);
    }
  }
}
