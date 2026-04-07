import 'package:equatable/equatable.dart';
import 'package:event_tap/features/home/data/models/event/event_model.dart';

sealed class PrivateEventsState extends Equatable {
  const PrivateEventsState();

  @override
  List<Object?> get props => [];
}

final class PrivateEventsInitial extends PrivateEventsState {
  const PrivateEventsInitial();
}

final class PrivateEventsLoading extends PrivateEventsState {
  const PrivateEventsLoading();
}

final class PrivateEventsLoadingMore extends PrivateEventsState {
  const PrivateEventsLoadingMore(this.events);

  final List<EventModel> events;

  @override
  List<Object?> get props => [events];
}

final class PrivateEventsSuccess extends PrivateEventsState {
  const PrivateEventsSuccess({
    required this.events,
    required this.hasReachedMax,
    required this.currentPage,
  });

  final List<EventModel> events;
  final bool hasReachedMax;
  final int currentPage;

  @override
  List<Object?> get props => [events, hasReachedMax, currentPage];

  PrivateEventsSuccess copyWith({
    List<EventModel>? events,
    bool? hasReachedMax,
    int? currentPage,
  }) {
    return PrivateEventsSuccess(
      events: events ?? this.events,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

final class PrivateEventsFailure extends PrivateEventsState {
  const PrivateEventsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class PrivateEventsEmpty extends PrivateEventsState {
  const PrivateEventsEmpty();
}
