import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/app/app_state/services/auth_session_manager.dart';
import 'package:starry_app/app/app_state/services/user_local_data_source.dart';
import 'package:starry_app/app/app_state/usecase/restore_session_use_case.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/dependencies/dependencies_dev.dart';
import 'package:starry_app/features/authentication/ui/signup/bloc/signup_bloc.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';
part 'authentication_bloc.freezed.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  final AuthSessionManager _sessionManager;
  final UserLocalDataSource _userLocalDataSource;

  AuthenticationBloc({
    required AuthSessionManager sessionManager,
    required UserLocalDataSource userLocalDataSource,
  }) : _sessionManager = sessionManager,
       _userLocalDataSource = userLocalDataSource,
       super(const _Unknown()) {
    on<_AppStarted>(_onAppStarted);
    on<_UserLoggedIn>(_onUserLoggedIn);
    on<_UserLoggedOut>(_onUserLoggedOut);
  }

  Future<void> _onAppStarted(
    _AppStarted event,
    Emitter<AuthenticationState> emit,
  ) async {
    final result = await getit<RestoreSessionUseCase>().call();
    appLogger.i(result);
    emit(result);
  }

  Future<void> _onUserLoggedIn(
    _UserLoggedIn event,
    Emitter<AuthenticationState> emit,
  ) async {
    await _sessionManager.setToken(event.token);
    appLogger.i('Login successful : Token = ${event.token}');
    emit(AuthenticationState.authenticated(userType: event.userType));
  }

  Future<void> _onUserLoggedOut(
    _UserLoggedOut event,
    Emitter<AuthenticationState> emit,
  ) async {
    appLogger.i('Logout operation running');
    await _sessionManager.clearSession();
    await _userLocalDataSource.deleteUser();
    emit(const AuthenticationState.unAuthenticated());
  }
}
