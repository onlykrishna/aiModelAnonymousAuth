import 'dart:async';
import 'package:ai_explorer/core/usecase/usecase.dart';
import 'package:ai_explorer/core/utils/app_logger.dart';
import 'package:ai_explorer/features/notifications/data/data_source/notifications_data_source.dart';
import 'package:ai_explorer/features/notifications/data/entity/notification_entity.dart';
import 'package:ai_explorer/features/notifications/domain/model/notification_model.dart';
import 'package:ai_explorer/features/notifications/domain/usecases/get_fcm_token.dart';
import 'package:ai_explorer/features/notifications/domain/usecases/get_local_notifications.dart';
import 'package:ai_explorer/features/notifications/domain/usecases/request_notification_permission.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:uuid/uuid.dart';
import 'notifications_event.dart';
import 'notifications_state.dart';

class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  final GetFCMToken _getFCMToken;
  final RequestNotificationPermission _requestPermission;
  final GetLocalNotifications _getLocalNotifications;
  final NotificationsDataSource _dataSource;

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  static const _channel = AndroidNotificationChannel(
    'ai_model_alerts',
    'AI Model Alerts',
    description: 'Notifications for new AI models',
    importance: Importance.high,
  );

  NotificationsBloc({
    required GetFCMToken getFCMToken,
    required RequestNotificationPermission requestPermission,
    required GetLocalNotifications getLocalNotifications,
    required NotificationsDataSource notificationsDataSource,
  })  : _getFCMToken = getFCMToken,
        _requestPermission = requestPermission,
        _getLocalNotifications = getLocalNotifications,
        _dataSource = notificationsDataSource,
        super(const NotificationsInitial()) {
    on<InitializeNotificationsEvent>(_onInitialize);
    on<NotificationReceivedEvent>(_onNotificationReceived);
    on<NotificationTappedEvent>(_onNotificationTapped);
    on<MarkNotificationReadEvent>(_onMarkRead);
    on<ClearAllNotificationsEvent>(_onClearAll);
  }

  Future<void> _onInitialize(
    InitializeNotificationsEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    // 1. Request permission
    final permResult = await _requestPermission(const NoParams());
    bool granted = false;
    permResult.fold((_) => granted = false, (r) => granted = r);

    if (!granted) {
      emit(const NotificationsPermissionDeniedState());
      return;
    }

    // 2. Initialize Local Notifications
    await _localNotifications.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
      onDidReceiveNotificationResponse: (details) {
        if (details.payload != null) {
          add(NotificationTappedEvent(details.payload));
        }
      },
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    // 3. Get FCM Token
    final tokenResult = await _getFCMToken(const NoParams());
    String? token;
    tokenResult.fold((_) => token = null, (t) => token = t);
    AppLogger.info('FCM Token: $token');

    // 4. Subscribe to Topic
    await FirebaseMessaging.instance.subscribeToTopic('new_models');
    AppLogger.info('Subscribed to new_models FCM topic');

    // 5. Setup Handlers
    FirebaseMessaging.onMessage.listen((msg) {
      add(NotificationReceivedEvent(msg));
    });

    FirebaseMessaging.onMessageOpenedApp.listen((msg) {
      add(NotificationTappedEvent(msg.data['modelId']));
    });

    final initial = await FirebaseMessaging.instance.getInitialMessage();
    if (initial != null) {
      add(NotificationTappedEvent(initial.data['modelId']));
    }

    // 6. Load History
    final historyResult = await _getLocalNotifications(const NoParams());
    List<NotificationModel> history = [];
    historyResult.fold((_) => history = [], (h) => history = h);

    emit(NotificationsReadyState(fcmToken: token, history: history));
  }

  Future<void> _onNotificationReceived(
    NotificationReceivedEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    final msg = event.message;
    final id = const Uuid().v4();
    final modelId = msg.data['modelId'];
    
    final notification = NotificationModel(
      id: id,
      title: msg.notification?.title ?? 'New AI Model Added!',
      body: msg.notification?.body ?? 'Check out the latest model',
      modelId: modelId,
      receivedAt: DateTime.now().millisecondsSinceEpoch,
      isRead: false,
    );

    // Save to history
    await _dataSource.saveNotification(NotificationEntity.fromModel(notification));

    // Show local notification
    await _localNotifications.show(
      id: msg.hashCode,
      title: notification.title,
      body: notification.body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          channelDescription: _channel.description,
          importance: Importance.high,
          priority: Priority.high,
          color: const Color(0xFF00D4FF),
        ),
      ),
      payload: modelId,
    );

    if (state is NotificationsReadyState) {
      final currentState = state as NotificationsReadyState;
      emit(NotificationArrivedState(
        notification: notification,
        history: [notification, ...currentState.history],
      ));
      // Re-emit ready state to maintain consistency
      emit(NotificationsReadyState(
        fcmToken: currentState.fcmToken,
        history: [notification, ...currentState.history],
      ));
    }
  }

  Future<void> _onNotificationTapped(
    NotificationTappedEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    // Navigation is handled via BlocListener in UI
  }

  Future<void> _onMarkRead(
    MarkNotificationReadEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    await _dataSource.markAsRead(event.id);
    if (state is NotificationsReadyState) {
      final currentState = state as NotificationsReadyState;
      final updatedHistory = currentState.history.map((n) {
        if (n.id == event.id) return n.copyWith(isRead: true);
        return n;
      }).toList();
      emit(NotificationsReadyState(
        fcmToken: currentState.fcmToken,
        history: updatedHistory,
      ));
    }
  }

  Future<void> _onClearAll(
    ClearAllNotificationsEvent event,
    Emitter<NotificationsState> emit,
  ) async {
    await _dataSource.clearAll();
    if (state is NotificationsReadyState) {
      emit(NotificationsReadyState(
        fcmToken: (state as NotificationsReadyState).fcmToken,
        history: const [],
      ));
    }
  }
}
