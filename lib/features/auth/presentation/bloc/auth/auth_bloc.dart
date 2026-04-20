import 'package:ai_explorer/features/auth/domain/model/auth_model.dart';
import 'package:ai_explorer/features/auth/domain/usecases/check_auth_status.dart';
import 'package:ai_explorer/features/auth/domain/usecases/get_current_user.dart';
import 'package:ai_explorer/features/auth/domain/usecases/sign_in_anonymously.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignInAnonymously signInAnonymously;
  final CheckAuthStatus checkAuthStatus;
  final GetCurrentUser getCurrentUser;

  AuthBloc({
    required this.signInAnonymously,
    required this.checkAuthStatus,
    required this.getCurrentUser,
  }) : super(AuthInitial()) {
    on<CheckAuthStatusEvent>(_checkStatus);
    on<SignInAnonymouslyEvent>(_signInAnon);
  }

  Future<void> _checkStatus(
    CheckAuthStatusEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoadingState());
    final result = await checkAuthStatus(NoParams());
    await result.fold(
      (failure) async => emit(AuthErrorState(failure.message)),
      (signedIn) async {
        if (!signedIn) {
          emit(AuthUnauthenticatedState());
          return;
        }
        final userResult = await getCurrentUser(NoParams());
        userResult.fold(
          (failure) => emit(AuthErrorState(failure.message)),
          (user) => emit(AuthAuthenticatedState(user)),
        );
      },
    );
  }

  Future<void> _signInAnon(
    SignInAnonymouslyEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoadingState());
    final result = await signInAnonymously(NoParams());
    result.fold(
      (failure) => emit(AuthErrorState(failure.message)),
      (user) => emit(AuthAuthenticatedState(user)),
    );
  }
}

