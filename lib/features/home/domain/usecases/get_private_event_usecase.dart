import 'package:dartz/dartz.dart';
import 'package:event_tap/core/failures/failure.dart';
import 'package:event_tap/core/utils/string_helpers.dart';
import 'package:event_tap/features/home/data/models/event/private_events_page_result.dart';
import 'package:event_tap/features/home/domain/repositories/base_home_repo.dart';

class GetPrivateEventUsecase {
  final BaseHomeRepo repo;
  GetPrivateEventUsecase({required this.repo});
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
    return await repo.getPrivateEvent(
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
