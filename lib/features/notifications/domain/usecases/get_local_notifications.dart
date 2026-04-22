import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';
import 'package:ai_explorer/features/notifications/domain/model/notification_model.dart';
import 'package:ai_explorer/features/notifications/domain/repository/notifications_repository.dart';

class GetLocalNotifications implements UseCase<List<NotificationModel>, NoParams> {
  final NotificationsRepository _repository;

  const GetLocalNotifications(this._repository);

  @override
  ResultFuture<List<NotificationModel>> call(NoParams params) async {
    return _repository.getLocalNotifications();
  }
}
