import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';

import '../model/auth_model.dart';
import '../repository/auth_repository.dart';

class NoParams {
  const NoParams();
}

class SignInAnonymously implements UseCase<AuthModel, NoParams> {
  final AuthRepository authRepository;
  const SignInAnonymously({required this.authRepository});

  @override
  ResultFuture<AuthModel> call(NoParams params) async {
    return await authRepository.signInAnonymously();
  }
}

