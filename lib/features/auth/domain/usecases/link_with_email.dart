import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';

import '../repository/auth_repository.dart';

class LinkWithEmailParams {
  final String email;
  final String password;
  const LinkWithEmailParams(this.email, this.password);
}

class LinkWithEmail implements UseCase<void, LinkWithEmailParams> {
  final AuthRepository authRepository;
  const LinkWithEmail({required this.authRepository});

  @override
  ResultFuture<void> call(LinkWithEmailParams params) async {
    return await authRepository.linkWithEmail(params.email, params.password);
  }
}
