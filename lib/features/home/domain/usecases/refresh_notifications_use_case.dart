import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/features/home/data/models/notifications/notifications_model.dart';
import 'package:event_tap/features/home/domain/repositories/base_home_repo.dart';

class RefreshNotificationsUseCase {
  final BaseHomeRepo repo;
  RefreshNotificationsUseCase({required this.repo});
  Future<Either<Failure, List<NotificationModel>>> call() async {
    return await repo.refreshNotifications();
  }
}
