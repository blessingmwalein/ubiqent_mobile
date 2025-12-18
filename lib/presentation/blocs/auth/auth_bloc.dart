import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/errors/failures.dart';
import '../../../data/repositories/auth_repository_impl.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc({required this.authRepository}) : super(AuthInitial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthLoginRequested>(_onAuthLoginRequested);
    on<AuthRegisterRequested>(_onAuthRegisterRequested);
    on<AuthSocialLoginRequested>(_onAuthSocialLoginRequested);
    on<AuthLogoutRequested>(_onAuthLogoutRequested);
    on<AuthForgotPasswordRequested>(_onAuthForgotPasswordRequested);
    on<AuthResetPasswordRequested>(_onAuthResetPasswordRequested);
  }

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final isLoggedIn = await authRepository.isLoggedIn();
    if (isLoggedIn) {
      final result = await authRepository.getCurrentUser();
      result.fold(
        (failure) => emit(AuthUnauthenticated()),
        (authResponse) {
          if (authResponse.user != null) {
            emit(AuthAuthenticated(
              user: authResponse.user!,
              account: authResponse.account,
            ));
          } else {
            emit(AuthUnauthenticated());
          }
        },
      );
    } else {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> _onAuthLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await authRepository.login(event.email, event.password);
    result.fold(
      (failure) {
        if (failure is ValidationFailure) {
          emit(AuthError(
            message: failure.message,
            validationErrors: failure.errors,
          ));
        } else {
          emit(AuthError(message: failure.message));
        }
      },
      (authResponse) {
        if (authResponse.user != null) {
          emit(AuthAuthenticated(
            user: authResponse.user!,
            account: authResponse.account,
          ));
        } else {
          emit(const AuthError(message: 'Login failed: User data not found'));
        }
      },
    );
  }

  Future<void> _onAuthRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await authRepository.register(
      event.name,
      event.email,
      event.password,
    );
    result.fold(
      (failure) {
        if (failure is ValidationFailure) {
          emit(AuthError(
            message: failure.message,
            validationErrors: failure.errors,
          ));
        } else {
          emit(AuthError(message: failure.message));
        }
      },
      (authResponse) {
        if (authResponse.user != null) {
          emit(AuthAuthenticated(
            user: authResponse.user!,
            account: authResponse.account,
          ));
        } else {
          emit(const AuthError(message: 'Registration failed: User data not found'));
        }
      },
    );
  }

  Future<void> _onAuthSocialLoginRequested(
    AuthSocialLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await authRepository.socialLogin(
      event.provider,
      event.accessToken,
    );
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (authResponse) {
        if (authResponse.user != null) {
          emit(AuthAuthenticated(
            user: authResponse.user!,
            account: authResponse.account,
          ));
        } else {
          emit(const AuthError(message: 'Social login failed: User data not found'));
        }
      },
    );
  }

  Future<void> _onAuthLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await authRepository.logout();
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(AuthUnauthenticated()),
    );
  }

  Future<void> _onAuthForgotPasswordRequested(
    AuthForgotPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await authRepository.forgotPassword(event.email);
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(const AuthForgotPasswordSuccess(
        message: 'Password reset link sent to your email',
      )),
    );
  }

  Future<void> _onAuthResetPasswordRequested(
    AuthResetPasswordRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    final result = await authRepository.resetPassword(
      event.email,
      event.password,
      event.token,
    );
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(const AuthResetPasswordSuccess(
        message: 'Password reset successfully',
      )),
    );
  }
}
