import 'package:equatable/equatable.dart';
import 'package:event_tap/features/home/data/models/event/event_model.dart';

sealed class PublicEventsState extends Equatable {
  const PublicEventsState();

  @override
  List<Object?> get props => [];
}

final class PublicEventsInitial extends PublicEventsState {
  const PublicEventsInitial();
}

final class PublicEventsLoading extends PublicEventsState {
  const PublicEventsLoading();
}

final class PublicEventsLoadingMore extends PublicEventsState {
  const PublicEventsLoadingMore(this.events);

  final List<EventModel> events;

  @override
  List<Object?> get props => [events];
}

final class PublicEventsSuccess extends PublicEventsState {
  const PublicEventsSuccess({
    required this.events,
    required this.hasReachedMax,
    required this.currentPage,
  });

  final List<EventModel> events;
  final bool hasReachedMax;
  final int currentPage;

  @override
  List<Object?> get props => [events, hasReachedMax, currentPage];

  PublicEventsSuccess copyWith({
    List<EventModel>? events,
    bool? hasReachedMax,
    int? currentPage,
  }) {
    return PublicEventsSuccess(
      events: events ?? this.events,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

final class PublicEventsFailure extends PublicEventsState {
  const PublicEventsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class PublicEventsEmpty extends PublicEventsState {
  const PublicEventsEmpty();
}
