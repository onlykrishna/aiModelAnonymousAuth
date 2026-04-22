import 'dart:convert';
import 'package:ai_explorer/features/notifications/data/data_source/notifications_data_source.dart';
import 'package:ai_explorer/features/notifications/data/entity/notification_entity.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationsDataSourceImp implements NotificationsDataSource {
  static const String _historyKey = 'notification_history';

  @override
  Future<String?> getFCMToken() async {
    return await FirebaseMessaging.instance.getToken();
  }

  @override
  Future<bool> requestPermission() async {
    final settings = await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    return settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;
  }

  @override
  Future<List<NotificationEntity>> getLocalNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_historyKey);
    if (raw == null) return [];
    final List list = jsonDecode(raw);
    return list
        .map((e) => NotificationEntity.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<bool> markAsRead(String id) async {
    final notifications = await getLocalNotifications();
    final index = notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      final updated = NotificationEntity(
        id: notifications[index].id,
        title: notifications[index].title,
        body: notifications[index].body,
        modelId: notifications[index].modelId,
        receivedAt: notifications[index].receivedAt,
        isRead: true,
      );
      notifications[index] = updated;
      await _saveAll(notifications);
      return true;
    }
    return false;
  }

  @override
  Future<bool> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    return await prefs.remove(_historyKey);
  }

  @override
  Future<void> saveNotification(NotificationEntity notification) async {
    final existing = await getLocalNotifications();
    existing.insert(0, notification);
    final trimmed = existing.take(50).toList();
    await _saveAll(trimmed);
  }

  Future<void> _saveAll(List<NotificationEntity> notifications) async {
    final prefs = await SharedPreferences.getInstance();
    final raw =
        jsonEncode(notifications.map((e) => e.toJson()).toList());
    await prefs.setString(_historyKey, raw);
  }
}
