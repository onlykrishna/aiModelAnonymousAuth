import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';
import 'package:ai_explorer/features/notifications/domain/repository/notifications_repository.dart';

class RequestNotificationPermission implements UseCase<bool, NoParams> {
  final NotificationsRepository _repository;

  const RequestNotificationPermission(this._repository);

  @override
  ResultFuture<bool> call(NoParams params) async {
    return _repository.requestPermission();
  }
}
