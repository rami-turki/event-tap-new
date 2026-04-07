import 'dart:async';

import 'package:dartz/dartz.dart' show Either, Left, Right, right;
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/features/home/data/datasources/local_categories_data_source.dart';
import 'package:event_tap/features/home/data/datasources/local_notifications_data_source.dart';
import 'package:event_tap/features/home/data/datasources/local_private_event_data_source.dart';
import 'package:event_tap/features/home/data/datasources/local_public_events_data_source.dart';
import 'package:event_tap/features/home/data/datasources/remote_categories.dart';
import 'package:event_tap/features/home/data/datasources/remote_notifications.dart';
import 'package:event_tap/features/home/data/datasources/remote_public_events.dart';
import 'package:event_tap/features/home/data/models/categories/categories_model.dart';
import 'package:event_tap/features/home/data/datasources/remote_private_events.dart';
import 'package:event_tap/features/home/data/models/event/public_events_page_result.dart';
import 'package:event_tap/features/home/data/models/event/private_events_page_result.dart';
import 'package:event_tap/features/home/data/models/notifications/notifications_model.dart';
import 'package:event_tap/features/home/domain/repositories/base_home_repo.dart';

class HomeRepoImpl extends BaseHomeRepo {
  final LocalNotificationsDataSource localNotificationsDataSource;
  final RemotePrivateEvents remotePrivateEvents;
  final RemotePublicEvents remotePublicEvents;
  final RemoteCategories remoteCategories;
  final RemoteNotifications remoteNotifications;
  final LocalCategoriesDataSource localCategoriesDataSource;
  final LocalPublicEventsDataSource localPublicEventsDataSource;
  final LocalPrivateEventDataSource localPrivateEventDataSource;
  HomeRepoImpl({
    required this.remotePrivateEvents,
    required this.remoteNotifications,
    required this.localNotificationsDataSource,
    required this.remotePublicEvents,
    required this.remoteCategories,
    required this.localCategoriesDataSource,
    required this.localPublicEventsDataSource,
    required this.localPrivateEventDataSource,
  });

  @override
  Future<Either<Failure, PrivateEventsPageResult>> getPrivateEvent({
    required int page,
    int? categoryId,
    String? text,
    int? cityId,
    String? from,
    String? to,
    String? longitude,
    String? latitude,
  }) async {
    try {
      final localPrivateEvents = await localPrivateEventDataSource
          .getPrivateEventsPage(
            categoryId: categoryId,
            page: page,
            text: text,
            cityId: cityId,
            from: from,
            to: to,
            longitude: longitude,
            latitude: latitude,
          );
      if (localPrivateEvents != null) {
        return Right(localPrivateEvents);
      }
      final result = await remotePrivateEvents.getPrivateEvents(
        page: page,
        categoryId: categoryId,
        text: text,
        cityId: cityId,
        from: from,
        to: to,
        longitude: longitude,
        latitude: latitude,
      );
      await localPrivateEventDataSource.savePrivateEventsPage(
        categoryId: categoryId,
        page: page,
        text: text,
        cityId: cityId,
        from: from,
        to: to,
        longitude: longitude,
        latitude: latitude,
        pageResult: result,
      );
      return Right(result);
    } catch (e) {
      return Left(failureFromException(e));
    }
  }

  @override
  Future<Either<Failure, PublicEventsPageResult>> getPublicEvent({
    required int page,
    int? categoryId,
    String? text,
    int? cityId,
    String? from,
    String? to,
    String? longitude,
    String? latitude,
  }) async {
    final useDefaultHomeQuery =
        page == 1 &&
        categoryId == null &&
        (text == null || text.isEmpty) &&
        cityId == null &&
        (from == null || from.isEmpty) &&
        (to == null || to.isEmpty) &&
        (longitude == null || longitude.isEmpty) &&
        (latitude == null || latitude.isEmpty);

    try {
      final result = await remotePublicEvents.getPublicEvents(
        page: page,
        categoryId: categoryId,
        text: text,
        cityId: cityId,
        from: from,
        to: to,
        longitude: longitude,
        latitude: latitude,
      );
      if (useDefaultHomeQuery) {
        await localPublicEventsDataSource.savePublicEventsPage(result);
      }
      unawaited(localPublicEventsDataSource.cachePublicEventsImages(result));
      return Right(result);
    } catch (e) {
      if (useDefaultHomeQuery) {
        final localPage = await localPublicEventsDataSource
            .getPublicEventsPage();
        if (localPage != null && localPage.events.isNotEmpty) {
          return Right(localPage);
        }
      }
      return Left(failureFromException(e));
    }
  }

  @override
  Future<Either<Failure, List<CategoriesModel>>> getCategories() async {
    try {
      final localCategories = await localCategoriesDataSource.getCategories();
      if (localCategories.isNotEmpty) {
        unawaited(
          localCategoriesDataSource.cacheCategoryImages(localCategories),
        );
        return right(localCategories);
      }
      final fetched = await remoteCategories.getCategories();
      await localCategoriesDataSource.saveCategories(fetched);
      unawaited(localCategoriesDataSource.cacheCategoryImages(fetched));
      return right(fetched);
    } catch (e) {
      return Left(failureFromException(e));
    }
  }

  @override
  Future<Either<Failure, List<NotificationModel>>> getNotifications() async {
    try {
      final localNotifications = await localNotificationsDataSource
          .getNotifications();
      if (localNotifications.isNotEmpty) {
        return right(localNotifications);
      }
      final result = await remoteNotifications.getNotifications();
      await localNotificationsDataSource.saveNotificationsList(result);
      return Right(result);
    } catch (e) {
      return Left(failureFromException(e));
    }
  }

  @override
  Future<Either<Failure, List<CategoriesModel>>> refreshCategories() async {
    try {
      final result = await remoteCategories.getCategories();
      await localCategoriesDataSource.saveCategories(result);
      unawaited(localCategoriesDataSource.cacheCategoryImages(result));
      return right(result);
    } catch (e) {
      return Left(failureFromException(e));
    }
  }

  @override
  Future<Either<Failure, List<NotificationModel>>>
  refreshNotifications() async {
    try {
      final result = await remoteNotifications.getNotifications();
      await localNotificationsDataSource.saveNotificationsList(result);
      return right(result);
    } catch (e) {
      return Left(failureFromException(e));
    }
  }

  @override
  Future<Either<Failure, PrivateEventsPageResult>> refreshPrivateEvent({
    required int page,
    int? categoryId,
    String? text,
    int? cityId,
    String? from,
    String? to,
    String? longitude,
    String? latitude,
  }) async {
    final useDefaultPrivateQuery =
        page == 1 &&
        categoryId == null &&
        (text == null || text.isEmpty) &&
        cityId == null &&
        (from == null || from.isEmpty) &&
        (to == null || to.isEmpty) &&
        (longitude == null || longitude.isEmpty) &&
        (latitude == null || latitude.isEmpty);

    try {
      final result = await remotePrivateEvents.getPrivateEvents(
        page: page,
        categoryId: categoryId,
        text: text,
        cityId: cityId,
        from: from,
        to: to,
        longitude: longitude,
        latitude: latitude,
      );
      if (useDefaultPrivateQuery) {
        await localPrivateEventDataSource.savePrivateEventsPage(
          categoryId: categoryId,
          page: page,
          text: text,
          cityId: cityId,
          from: from,
          to: to,
          longitude: longitude,
          latitude: latitude,
          pageResult: result,
        );
        unawaited(localPrivateEventDataSource.cachePrivateEventsImages(result));
      }
      return right(result);
    } catch (e) {
      return Left(failureFromException(e));
    }
  }
}
