import 'package:event_tap/core/constants/api_constants.dart';
import 'package:event_tap/core/network/api_consumer.dart';
import 'package:event_tap/features/home/data/models/notifications/notifications_model.dart';

class RemoteNotifications {
  final ApiConsumer api;
  RemoteNotifications({required this.api});
  Future<List<NotificationModel>> getNotifications() async {
    final response = await api.get(
      AuthApiConstants.getNotifications,
      requiresAuth: true,
    );

    if (response is List) {
      return response
          .map(
            (e) =>
                NotificationModel.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList();
    }

    if (response is Map && response['data'] is List) {
      final list = response['data'] as List;
      return list
          .map(
            (e) =>
                NotificationModel.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList();
    }

    throw const FormatException('Notifications response must be a list');
  }
}
