import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:starry_app/app/app_state/services/user_local_data_source.dart';
import 'package:starry_app/app/app_state/bloc/auth_event.dart';
import 'package:starry_app/app/app_state/services/auth_session_manager.dart';
import 'package:starry_app/app/app_state/bloc/auth_state.dart';
import 'package:starry_app/core/logger/logger.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthSessionManager _sessionManager;
  final UserLocalDataSource _userLocalDataSource;


  AuthBloc({required AuthSessionManager sessionManager, required UserLocalDataSource userLocalDataSource})
    : _sessionManager = sessionManager, _userLocalDataSource = userLocalDataSource,
      super(Unknown()) {
    on<AppStarted>(_onAppStarted);
    on<LoggedIn>(_onLoggedIn);
    on<LoggedOut>(_onLoggedOut);     

  }

  Future<void> _onAppStarted(AppStarted event, Emitter<AuthState> emit) async {
    final hasSession = await _sessionManager.restoreToken();
    emit(hasSession ? Authenticated() : UnAuthenticated());
  }

  Future<void> _onLoggedIn(LoggedIn event, Emitter<AuthState> emit) async {
    await _sessionManager.setToken(event.authToken);
    appLogger.i('Login successful : Token = ${event.authToken}');
    emit(Authenticated());
  }

  Future<void> _onLoggedOut(LoggedOut event, Emitter<AuthState> emit) async {
    appLogger.i('Logout operation running');
    await _sessionManager.clearToken();
    await _userLocalDataSource.deleteUser();
    emit(UnAuthenticated());
  }
}
