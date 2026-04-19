import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';

import '../repository/auth_repository.dart';
import 'sign_in_anonymously.dart';

class CheckAuthStatus implements UseCase<bool, NoParams> {
  final AuthRepository authRepository;
  const CheckAuthStatus({required this.authRepository});

  @override
  ResultFuture<bool> call(NoParams params) async {
    return await authRepository.isSignedIn();
  }
}

