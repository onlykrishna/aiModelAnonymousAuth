import 'package:ai_explorer/features/notifications/data/entity/notification_entity.dart';

abstract interface class NotificationsDataSource {
  Future<String?> getFCMToken();
  Future<bool> requestPermission();
  Future<List<NotificationEntity>> getLocalNotifications();
  Future<bool> markAsRead(String id);
  Future<bool> clearAll();
  Future<void> saveNotification(NotificationEntity notification);
}
