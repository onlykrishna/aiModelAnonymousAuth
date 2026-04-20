import 'package:ai_explorer/core/error_handling/typedef.dart';

import '../model/auth_model.dart';

abstract interface class AuthRepository {
  ResultFuture<AuthModel> signInAnonymously();
  ResultFuture<bool> isSignedIn();
  ResultFuture<AuthModel> getCurrentUser();
  ResultFuture<void> linkWithGoogle();
  ResultFuture<void> linkWithEmail(String email, String password);
}

