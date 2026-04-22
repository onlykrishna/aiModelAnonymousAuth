import 'package:ai_explorer/core/error_handling/failure.dart';
import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/features/notifications/domain/model/notification_model.dart';

abstract interface class NotificationsRepository {
  ResultFuture<String?> getFCMToken();
  ResultFuture<bool> requestPermission();
  ResultFuture<List<NotificationModel>> getLocalNotifications();
  ResultFuture<bool> markAsRead(String notificationId);
  ResultFuture<bool> clearAllNotifications();
}
