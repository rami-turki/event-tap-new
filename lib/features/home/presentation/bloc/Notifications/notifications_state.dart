import 'package:equatable/equatable.dart';
import 'package:event_tap/features/home/data/models/notifications/notifications_model.dart';

sealed class NotificationsState extends Equatable {
  const NotificationsState();

  @override
  List<Object?> get props => [];
}

final class NotificationsInitial extends NotificationsState {
  const NotificationsInitial();
}

final class NotificationsLoading extends NotificationsState {
  const NotificationsLoading();
}

final class NotificationsSuccess extends NotificationsState {
  const NotificationsSuccess(this.notifications);

  final List<NotificationModel> notifications;

  @override
  List<Object?> get props => [notifications];
}

final class NotificationsFailure extends NotificationsState {
  const NotificationsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class NotificationsEmpty extends NotificationsState {
  const NotificationsEmpty();
}
