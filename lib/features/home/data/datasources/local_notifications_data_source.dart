import 'package:event_tap/core/cache/cache_helper.dart';
import 'package:event_tap/features/home/data/models/notifications/notifications_model.dart';

class LocalNotificationsDataSource {
  final CacheHelper cacheHelper;
  LocalNotificationsDataSource({required this.cacheHelper});
  Future<List<NotificationModel>> getNotifications() async {
    return await cacheHelper.getNotificationsList();
  }

  Future<void> saveNotifications(List<NotificationModel> notifications) async {
    await cacheHelper.saveNotifications(notifications);
  }

  // get notifications
  Future<List<NotificationModel>> getNotificationsList() async {
    return await cacheHelper.getNotificationsList();
  }

  Future<void> saveNotificationsList(
    List<NotificationModel> notifications,
  ) async {
    await cacheHelper.saveNotifications(notifications);
  }
}
