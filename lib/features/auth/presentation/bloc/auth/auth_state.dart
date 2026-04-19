part of 'auth_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoadingState extends AuthState {}

final class AuthAuthenticatedState extends AuthState {
  final AuthModel user;
  AuthAuthenticatedState(this.user);
}

final class AuthUnauthenticatedState extends AuthState {}

final class AuthErrorState extends AuthState {
  final String message;
  AuthErrorState(this.message);
}

