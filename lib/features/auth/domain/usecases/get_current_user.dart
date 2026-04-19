import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';

import '../model/auth_model.dart';
import '../repository/auth_repository.dart';
import 'sign_in_anonymously.dart';

class GetCurrentUser implements UseCase<AuthModel, NoParams> {
  final AuthRepository authRepository;
  const GetCurrentUser({required this.authRepository});

  @override
  ResultFuture<AuthModel> call(NoParams params) async {
    return await authRepository.getCurrentUser();
  }
}

