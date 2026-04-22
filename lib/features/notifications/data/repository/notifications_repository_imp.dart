import 'package:ai_explorer/core/error_handling/failure.dart';
import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/features/notifications/data/data_source/notifications_data_source.dart';
import 'package:ai_explorer/features/notifications/domain/model/notification_model.dart';
import 'package:ai_explorer/features/notifications/domain/repository/notifications_repository.dart';
import 'package:dartz/dartz.dart';

class NotificationsRepositoryImp implements NotificationsRepository {
  final NotificationsDataSource _dataSource;

  const NotificationsRepositoryImp(this._dataSource);

  @override
  ResultFuture<String?> getFCMToken() async {
    try {
      final token = await _dataSource.getFCMToken();
      return Right(token);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  ResultFuture<bool> requestPermission() async {
    try {
      final result = await _dataSource.requestPermission();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  ResultFuture<List<NotificationModel>> getLocalNotifications() async {
    try {
      final entities = await _dataSource.getLocalNotifications();
      return Right(entities.map((e) => e.toModel()).toList());
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  ResultFuture<bool> markAsRead(String notificationId) async {
    try {
      final result = await _dataSource.markAsRead(notificationId);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  ResultFuture<bool> clearAllNotifications() async {
    try {
      final result = await _dataSource.clearAll();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
