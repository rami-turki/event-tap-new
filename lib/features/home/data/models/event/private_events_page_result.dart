import 'package:event_tap/features/home/data/models/event/event_model.dart';

class PrivateEventsPageResult {
  const PrivateEventsPageResult({
    required this.events,
    required this.currentPage,
    required this.lastPage,
    required this.total,
  });

  final List<EventModel> events;
  final int currentPage;
  final int lastPage;
  final int total;

  bool get hasReachedMax => currentPage >= lastPage;
}
