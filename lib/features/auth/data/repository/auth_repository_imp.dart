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
      return left(APIFailure(message: e.message, statusCode: 0));
    } catch (error) {
      return left(
        RemoteFailure(
          message: 'Failed to sign in: ${error.toString()}',
          statusCode: error.hashCode,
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
      return left(APIFailure(message: e.message, statusCode: 0));
    } catch (error) {
      return left(
        RemoteFailure(
          message: 'Failed to check auth: ${error.toString()}',
          statusCode: error.hashCode,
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
      return left(APIFailure(message: e.message, statusCode: 0));
    } catch (error) {
      return left(
        RemoteFailure(
          message: 'Failed to get user: ${error.toString()}',
          statusCode: error.hashCode,
        ),
      );
    }
  }
}

