import 'package:ai_explorer/core/error_handling/exceptions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../entity/auth_entity.dart';
import 'auth_data_source.dart';

class AuthDataSourceFirebaseImp implements AuthDataSource {
  final FirebaseAuth firebaseAuth;

  const AuthDataSourceFirebaseImp({required this.firebaseAuth});

  @override
  Future<bool> isSignedIn() async {
    return firebaseAuth.currentUser != null;
  }

  @override
  Future<AuthEntity> signInAnonymously() async {
    try {
      final cred = await firebaseAuth.signInAnonymously();
      final user = cred.user;
      if (user == null) {
        throw const ServerException(message: 'No user returned from Firebase.');
      }
      return AuthEntity(uid: user.uid, isAnonymous: user.isAnonymous);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<AuthEntity> getCurrentUser() async {
    final user = firebaseAuth.currentUser;
    if (user == null) {
      throw const ServerException(message: 'No signed-in user.');
    }
    return AuthEntity(uid: user.uid, isAnonymous: user.isAnonymous);
  }

  @override
  Future<void> linkWithGoogle() async {
    try {
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) throw const ServerException(message: 'Google sign in aborted');
      final googleAuth = await googleUser.authentication;
      final cred = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );
      await firebaseAuth.currentUser?.linkWithCredential(cred);
    } on FirebaseAuthException catch (e) {
      throw ServerException(message: e.message ?? 'Auth exception');
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<void> linkWithEmail(String email, String password) async {
    try {
      final cred = EmailAuthProvider.credential(email: email, password: password);
      await firebaseAuth.currentUser?.linkWithCredential(cred);
    } on FirebaseAuthException catch (e) {
      throw ServerException(message: e.message ?? 'Auth exception');
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}

