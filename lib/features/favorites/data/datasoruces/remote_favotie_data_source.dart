import 'package:event_tap/core/constants/api_constants.dart';
import 'package:event_tap/core/exceptions/exceptions.dart';
import 'package:event_tap/core/network/api_consumer.dart';

class RemoteFavotieDataSource {
  final ApiConsumer api;
  RemoteFavotieDataSource({required this.api});

  Future<List<int>> toggleFavorite(List<int> categoryIds) async {
    final response = await api.put(
      AuthApiConstants.toggleFavorite,
      requiresAuth: true,
      data: {'categories': categoryIds},
    );
    return _parseFavoriteIdsResponse(response);
  }

  /// Handles `{"success":true,"data":[]}` and legacy raw list responses.
  List<int> _parseFavoriteIdsResponse(dynamic response) {
    if (response is Map) {
      final map = Map<String, dynamic>.from(response);
      if (map['success'] == false) {
        final msg = map['message'];
        throw ServerException(
          msg is String && msg.trim().isNotEmpty
              ? msg.trim()
              : 'Could not update favorites.',
        );
      }
      final data = map['data'];
      if (data == null) return [];
      if (data is! List) {
        throw ServerException(
          'Invalid favorites response: data is not a list.',
        );
      }
      return _listToCategoryIds(data);
    }

    if (response is List) {
      return _listToCategoryIds(response);
    }

    throw ServerException('Invalid favorites response shape.');
  }

  List<int> _listToCategoryIds(List<dynamic> list) {
    return list.map((e) {
      if (e is int) return e;
      if (e is num) return e.toInt();
      if (e is Map) {
        final id = e['id'] ?? e['category_id'];
        if (id is int) return id;
        if (id is num) return id.toInt();
      }
      return int.parse(e.toString());
    }).toList();
  }
}
