import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../core/utils/exceptions.dart';
import 'auth_event.dart';
import 'auth_state.dart';


class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc({required this.authRepository}) : super(AuthInitial()) {
    on<CheckAuthStatusEvent>(_onCheckAuthStatus);
    on<LoginEvent>(_onLogin);
    on<SignupEvent>(_onSignup);
    on<LogoutEvent>(_onLogout);
  }

  Future<void> _onCheckAuthStatus(
      CheckAuthStatusEvent event,
      Emitter<AuthState> emit,
      ) async {
    try {
      emit(AuthLoading());
      final isLoggedIn = await authRepository.isLoggedIn();

      if (isLoggedIn) {
        final user = await authRepository.getCurrentUser();
        if (user != null) {
          emit(Authenticated(user));
        } else {
          emit(Unauthenticated());
        }
      } else {
        emit(Unauthenticated());
      }
    } catch (e) {
      emit(Unauthenticated());
    }
  }

  Future<void> _onLogin(
      LoginEvent event,
      Emitter<AuthState> emit,
      ) async {
    try {
      emit(AuthLoading());
      final user = await authRepository.login(event.email, event.password);
      emit(Authenticated(user));
    } on AuthException catch (e) {
      emit(AuthError(e.message));
      emit(Unauthenticated());
    } catch (e) {
      emit(const AuthError('An unexpected error occurred'));
      emit(Unauthenticated());
    }
  }

  Future<void> _onSignup(
      SignupEvent event,
      Emitter<AuthState> emit,
      ) async {
    try {
      emit(AuthLoading());
      final user = await authRepository.signup(
        event.email,
        event.name,
        event.password,
      );
      emit(Authenticated(user));
    } on AuthException catch (e) {
      emit(AuthError(e.message));
      emit(Unauthenticated());
    } catch (e) {
      emit(const AuthError('An unexpected error occurred'));
      emit(Unauthenticated());
    }
  }

  Future<void> _onLogout(
      LogoutEvent event,
      Emitter<AuthState> emit,
      ) async {
    try {
      await authRepository.logout();
      emit(Unauthenticated());
    } catch (e) {
      emit(const AuthError('Logout failed'));
    }
  }
}