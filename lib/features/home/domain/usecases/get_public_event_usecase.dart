import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/core/utils/string_helpers.dart';
import 'package:event_tap/features/home/data/models/event/public_events_page_result.dart';
import 'package:event_tap/features/home/domain/repositories/base_home_repo.dart';

class GetPublicEventUsecase {
  final BaseHomeRepo repo;
  GetPublicEventUsecase({required this.repo});

  Future<Either<Failure, PublicEventsPageResult>> call({
    required int page,
    int? categoryId,
    String? text,
    int? cityId,
    String? from,
    String? to,
    String? longitude,
    String? latitude,
  }) async {
    return await repo.getPublicEvent(
      page: page,
      categoryId: categoryId,
      text: emptyToNull(text),
      cityId: cityId,
      from: emptyToNull(from),
      to: emptyToNull(to),
      longitude: emptyToNull(longitude),
      latitude: emptyToNull(latitude),
    );
  }
}
