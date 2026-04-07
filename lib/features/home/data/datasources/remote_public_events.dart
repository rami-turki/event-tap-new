import 'package:event_tap/core/constants/api_constants.dart';
import 'package:event_tap/core/network/api_consumer.dart';
import 'package:event_tap/features/home/data/models/event/event_model.dart';
import 'package:event_tap/features/home/data/models/event/public_events_page_result.dart';

class RemotePublicEvents {
  final ApiConsumer api;
  RemotePublicEvents({required this.api});

  Future<PublicEventsPageResult> getPublicEvents({
    required int page,
    int? categoryId,
    String? text,
    int? cityId,
    String? from,
    String? to,
    String? longitude,
    String? latitude,
  }) async {
    final body = <String, dynamic>{
      'page': page,
      'category_id': categoryId,
      'city_id': cityId,
      'text': text,
      'from': from,
      'to': to,
      'longitude': longitude,
      'latitude': latitude,
    };

    final response = await api.post(
      AuthApiConstants.getPublicEvents,
      data: body,
      requiresAuth: false,
    );

    if (response is Map) {
      return _parsePaginatedResponse(Map<String, dynamic>.from(response));
    }
    if (response is List) {
      final events = response
          .map((e) => EventModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
      return PublicEventsPageResult(
        events: events,
        currentPage: 1,
        lastPage: 1,
        total: events.length,
      );
    }
    throw FormatException(
      'Public events: expected Map or List, got ${response.runtimeType}',
    );
  }

  PublicEventsPageResult _parsePaginatedResponse(Map<String, dynamic> json) {
    final rawData = json['data'];
    final list = rawData is List ? rawData : <dynamic>[];

    final events = list
        .map((e) => EventModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();

    final currentPage = (json['current_page'] as num?)?.toInt() ?? 1;
    final lastPage = (json['last_page'] as num?)?.toInt() ?? 1;
    final total = (json['total'] as num?)?.toInt() ?? events.length;

    return PublicEventsPageResult(
      events: events,
      currentPage: currentPage,
      lastPage: lastPage,
      total: total,
    );
  }
}
