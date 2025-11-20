import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/blocs/auth/auth_event.dart';
import 'package:task_manager/blocs/auth/auth_state.dart';
import 'package:task_manager/data/repositories/auth_repository.dart';

class AuthBloc extends Bloc {
  final AuthRepository _authRepository;

  AuthBloc({required AuthRepository authRepository})
      : _authRepository = authRepository,
        super(AuthInitial()) {
    on(_onAuthCheckRequested);
    on(_onAuthLoginRequested);
    on(_onAuthRegisterRequested);
    on(_onAuthLogoutRequested);
  }

  Future _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter emit,
  ) async {
    emit(AuthLoading());
    
    try {
      final isLoggedIn = await _authRepository.isLoggedIn();
      
      if (isLoggedIn) {
        final user = await _authRepository.getCurrentUser();
        emit(AuthAuthenticated(user: user));
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      emit(AuthUnauthenticated());
    }
  }

  Future _onAuthLoginRequested(
    AuthLoginRequested event,
    Emitter emit,
  ) async {
    emit(AuthLoading());
    
    try {
      final user = await _authRepository.login(
        email: event.email,
        password: event.password,
      );
      emit(AuthAuthenticated(user: user));
    } catch (e) {
      emit(AuthError(message: e.toString().replaceAll('Exception: ', '')));
      emit(AuthUnauthenticated());
    }
  }

  Future _onAuthRegisterRequested(
    AuthRegisterRequested event,
    Emitter emit,
  ) async {
    emit(AuthLoading());
    
    try {
      final user = await _authRepository.register(
        name: event.name,
        email: event.email,
        password: event.password,
        passwordConfirmation: event.passwordConfirmation,
      );
      emit(AuthAuthenticated(user: user));
    } catch (e) {
      emit(AuthError(message: e.toString().replaceAll('Exception: ', '')));
      emit(AuthUnauthenticated());
    }
  }

  Future _onAuthLogoutRequested(
    AuthLogoutRequested event,
    Emitter emit,
  ) async {
    await _authRepository.logout();
    emit(AuthUnauthenticated());
  }
}