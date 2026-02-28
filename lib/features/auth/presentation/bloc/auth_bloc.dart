import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_technical_test/features/auth/domain/entities/app_user.dart';
import 'package:flutter_technical_test/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_technical_test/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_technical_test/features/auth/domain/usecases/logout_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required LoginUseCase loginUseCase,
    required LogoutUseCase logoutUseCase,
    required AuthRepository authRepository,
  })  : _loginUseCase = loginUseCase,
        _logoutUseCase = logoutUseCase,
        _authRepository = authRepository,
        super(const AuthState()) {
    on<AuthSessionChecked>(_onSessionChecked);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
  }

  final LoginUseCase _loginUseCase;
  final LogoutUseCase _logoutUseCase;
  final AuthRepository _authRepository;

  Future<void> _onSessionChecked(AuthSessionChecked event, Emitter<AuthState> emit) async {
    final userOption = await _authRepository.getActiveUser();
    userOption.fold(
      () => emit(state.copyWith(status: AuthStatus.unauthenticated)),
      (AppUser user) => emit(state.copyWith(status: AuthStatus.authenticated, user: user)),
    );
  }

  Future<void> _onLoginRequested(AuthLoginRequested event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.authenticating, errorMessage: null));
    final result = await _loginUseCase(email: event.email, password: event.password);
    result.fold(
      (failure) => emit(state.copyWith(status: AuthStatus.failure, errorMessage: failure.message)),
      (user) => emit(state.copyWith(status: AuthStatus.authenticated, user: user, errorMessage: null)),
    );
  }

  Future<void> _onLogoutRequested(AuthLogoutRequested event, Emitter<AuthState> emit) async {
    await _logoutUseCase();
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }
}
