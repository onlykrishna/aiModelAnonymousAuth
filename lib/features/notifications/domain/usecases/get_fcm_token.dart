import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';
import 'package:ai_explorer/features/notifications/domain/repository/notifications_repository.dart';

class GetFCMToken implements UseCase<String?, NoParams> {
  final NotificationsRepository _repository;

  const GetFCMToken(this._repository);

  @override
  ResultFuture<String?> call(NoParams params) async {
    return _repository.getFCMToken();
  }
}
