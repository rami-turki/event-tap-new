import 'package:equatable/equatable.dart';

sealed class PublicEventsEvent extends Equatable {
  const PublicEventsEvent();

  @override
  List<Object?> get props => [];
}

final class FetchPublicEvents extends PublicEventsEvent {
  const FetchPublicEvents({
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

final class LoadMorePublicEvents extends PublicEventsEvent {
  const LoadMorePublicEvents();
}

final class RefreshPublicEvents extends PublicEventsEvent {
  const RefreshPublicEvents();
}
