import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/features/home/data/models/categories/categories_model.dart';
import 'package:event_tap/features/home/data/models/event/public_events_page_result.dart';
import 'package:event_tap/features/home/data/models/event/private_events_page_result.dart';
import 'package:event_tap/features/home/data/models/notifications/notifications_model.dart';

abstract class BaseHomeRepo {
  Future<Either<Failure, PrivateEventsPageResult>> getPrivateEvent({
    required int page,
    int? categoryId,
    String? text,
    int? cityId,
    String? from,
    String? to,
    String? longitude,
    String? latitude,
  });

  Future<Either<Failure, PublicEventsPageResult>> getPublicEvent({
    required int page,
    int? categoryId,
    String? text,
    int? cityId,
    String? from,
    String? to,
    String? longitude,
    String? latitude,
  });

  Future<Either<Failure, List<CategoriesModel>>> getCategories();

  Future<Either<Failure, List<NotificationModel>>> getNotifications();

  Future<Either<Failure, List<CategoriesModel>>> refreshCategories();

  Future<Either<Failure, List<NotificationModel>>> refreshNotifications();

  Future<Either<Failure, PrivateEventsPageResult>> refreshPrivateEvent({
    required int page,
    int? categoryId,
    String? text,
    int? cityId,
    String? from,
    String? to,
    String? longitude,
    String? latitude,
  });
}
