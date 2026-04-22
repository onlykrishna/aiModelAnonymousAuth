import 'package:ai_explorer/features/notifications/domain/model/notification_model.dart';
import 'package:equatable/equatable.dart';

sealed class NotificationsState extends Equatable {
  const NotificationsState();

  @override
  List<Object?> get props => [];
}

class NotificationsInitial extends NotificationsState {
  const NotificationsInitial();
}

class NotificationsPermissionDeniedState extends NotificationsState {
  const NotificationsPermissionDeniedState();
}

class NotificationsReadyState extends NotificationsState {
  final String? fcmToken;
  final List<NotificationModel> history;

  const NotificationsReadyState({this.fcmToken, required this.history});

  @override
  List<Object?> get props => [fcmToken, history];
}

class NotificationArrivedState extends NotificationsState {
  final NotificationModel notification;
  final List<NotificationModel> history;

  const NotificationArrivedState({
    required this.notification,
    required this.history,
  });

  @override
  List<Object?> get props => [notification, history];
}

class NotificationsErrorState extends NotificationsState {
  final String message;
  const NotificationsErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
