import 'package:equatable/equatable.dart';

sealed class PrivateEventsEvent extends Equatable {
  const PrivateEventsEvent();

  @override
  List<Object?> get props => [];
}

final class FetchPrivateEvents extends PrivateEventsEvent {
  const FetchPrivateEvents({
    this.page = 1,
    this.categoryId,
    this.text,
    this.cityId,
    this.from,
    this.to,
    this.longitude,
    this.latitude,
  });

  final int page;
  final int? categoryId;
  final String? text;
  final int? cityId;
  final String? from;
  final String? to;
  final String? longitude;
  final String? latitude;

  @override
  List<Object?> get props => [
        page,
        categoryId,
        text,
        cityId,
        from,
        to,
        longitude,
        latitude,
      ];
}

final class LoadMorePrivateEvents extends PrivateEventsEvent {
  const LoadMorePrivateEvents();
}

final class RefreshPrivateEvents extends PrivateEventsEvent {
  const RefreshPrivateEvents();
}
