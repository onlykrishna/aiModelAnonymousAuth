import 'package:equatable/equatable.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

sealed class NotificationsEvent extends Equatable {
  const NotificationsEvent();

  @override
  List<Object?> get props => [];
}

class InitializeNotificationsEvent extends NotificationsEvent {
  const InitializeNotificationsEvent();
}

class NotificationReceivedEvent extends NotificationsEvent {
  final RemoteMessage message;
  const NotificationReceivedEvent(this.message);

  @override
  List<Object?> get props => [message];
}

class NotificationTappedEvent extends NotificationsEvent {
  final String? modelId;
  const NotificationTappedEvent(this.modelId);

  @override
  List<Object?> get props => [modelId];
}

class MarkNotificationReadEvent extends NotificationsEvent {
  final String id;
  const MarkNotificationReadEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class ClearAllNotificationsEvent extends NotificationsEvent {
  const ClearAllNotificationsEvent();
}
