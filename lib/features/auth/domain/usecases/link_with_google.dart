import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';

import '../repository/auth_repository.dart';

class LinkWithGoogle implements UseCase<void, NoParams> {
  final AuthRepository authRepository;
  const LinkWithGoogle({required this.authRepository});

  @override
  ResultFuture<void> call(NoParams params) async {
    return await authRepository.linkWithGoogle();
  }
}
