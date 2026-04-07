import 'package:event_tap/core/constants/api_constants.dart';
import 'package:event_tap/core/network/api_consumer.dart';
import 'package:event_tap/features/home/data/models/categories/categories_model.dart';

class RemoteCategories {
  final ApiConsumer api;

  RemoteCategories({required this.api});

  Future<List<CategoriesModel>> getCategories() async {
    final response = await api.post(
      AuthApiConstants.getCategories,
      requiresAuth: true,
    );

    if (response is List) {
      return response
          .map(
            (e) =>
                CategoriesModel.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList();
    }

    if (response is Map && response['data'] is List) {
      final list = response['data'] as List;
      return list
          .map(
            (e) =>
                CategoriesModel.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList();
    }

    throw const FormatException('Categories response must be a list');
  }
}
