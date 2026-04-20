import '../entity/auth_entity.dart';

abstract interface class AuthDataSource {
  Future<AuthEntity> signInAnonymously();
  Future<bool> isSignedIn();
  Future<AuthEntity> getCurrentUser();
  Future<void> linkWithGoogle();
  Future<void> linkWithEmail(String email, String password);
}

