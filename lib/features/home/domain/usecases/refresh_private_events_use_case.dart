import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/features/home/data/models/event/private_events_page_result.dart';
import 'package:event_tap/features/home/domain/repositories/base_home_repo.dart';

class RefreshPrivateEventsUseCase {
  final BaseHomeRepo repo;
  RefreshPrivateEventsUseCase({required this.repo});
  Future<Either<Failure, PrivateEventsPageResult>> call({
    required int page,
    int? categoryId,
    String? text,
    int? cityId,
    String? from,
    String? to,
    String? longitude,
    String? latitude,
  }) async {
    return await repo.refreshPrivateEvent(
      page: page,
      categoryId: categoryId,
      text: text,
      cityId: cityId,
      from: from,
      to: to,
      longitude: longitude,
      latitude: latitude,
    );
  }
}
