import 'package:ai_explorer/core/error_handling/exceptions.dart';
import 'package:ai_explorer/core/error_handling/failure.dart';
import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:dartz/dartz.dart';

import '../../domain/model/auth_model.dart';
import '../../domain/repository/auth_repository.dart';
import '../data_source/auth_data_source.dart';

class AuthRepositoryImp implements AuthRepository {
  final AuthDataSource authDataSource;
  const AuthRepositoryImp({required this.authDataSource});

  @override
  ResultFuture<AuthModel> signInAnonymously() async {
    try {
      final entity = await authDataSource.signInAnonymously();
      return right(entity.toModel());
    } on ServerException catch (e) {
      return left(ServerFailure(message: e.message));
    } catch (error) {
      return left(
        NetworkFailure(
          message: 'Failed to sign in: ${error.toString()}',
        ),
      );
    }
  }

  @override
  ResultFuture<bool> isSignedIn() async {
    try {
      final signedIn = await authDataSource.isSignedIn();
      return right(signedIn);
    } on ServerException catch (e) {
      return left(ServerFailure(message: e.message));
    } catch (error) {
      return left(
        NetworkFailure(
          message: 'Failed to check auth: ${error.toString()}',
        ),
      );
    }
  }

  @override
  ResultFuture<AuthModel> getCurrentUser() async {
    try {
      final entity = await authDataSource.getCurrentUser();
      return right(entity.toModel());
    } on ServerException catch (e) {
      return left(ServerFailure(message: e.message));
    } catch (error) {
      return left(
        NetworkFailure(
          message: 'Failed to get user: ${error.toString()}',
        ),
      );
    }
  }

  @override
  ResultFuture<void> linkWithGoogle() async {
    try {
      await authDataSource.linkWithGoogle();
      return right(null);
    } on ServerException catch (e) {
      return left(ServerFailure(message: e.message));
    } catch (e) {
      return left(NetworkFailure(message: e.toString()));
    }
  }

  @override
  ResultFuture<void> linkWithEmail(String email, String password) async {
    try {
      await authDataSource.linkWithEmail(email, password);
      return right(null);
    } on ServerException catch (e) {
      return left(ServerFailure(message: e.message));
    } catch (e) {
      return left(NetworkFailure(message: e.toString()));
    }
  }
}
