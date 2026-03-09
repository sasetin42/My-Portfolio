import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/authentication/data/repositories/authentication_repository.dart';
import 'package:starry_app/features/authentication/domain/model/auth_session_model.dart';
import 'package:starry_app/features/authentication/domain/model/request/login_request.dart';
import 'package:starry_app/app/app_state/services/secure_storage_service.dart';

part 'login_event.dart';
part 'login_state.dart';
part 'login_bloc.freezed.dart';
part 'login_bloc.g.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthenticationRepository _authenticationRepository;
  final SecureStorageService _secureStorageService;

  LoginBloc({
    required AuthenticationRepository authenticationRepository,
    required SecureStorageService secureStorageService,
  }) : _authenticationRepository = authenticationRepository,
       _secureStorageService = secureStorageService,
       super(LoginState.initial()) {
    on<_LoginRequested>(_onLoginRequested);
    on<_FormFieldChanged>(_onFormFieldChanged);
  }

  Future<void> _onLoginRequested(
    _LoginRequested event,
    Emitter<LoginState> emit,
  ) async {
    emit(state.copyWith(loginStatus: LoginOperationStatus.loading));

    final result = await _authenticationRepository.login(
      signInCredentials: LoginRequest(
        email: event.email,
        password: event.password,
      ),
    );

    switch (result) {
      case Ok():
        final session = AuthSessionModel(
          token: result.value.token,
          userType: result.value.userType,
        );

        await _secureStorageService.write<AuthSessionModel>(
          key: _secureStorageService.sessionKey,
          value: session,
        );

        emit(
          state.copyWith(
            loginStatus: LoginOperationStatus.success,
            authToken: result.value.token,
            userType: result.value.userType,
          ),
        );
      case Error():
        emit(
          state.copyWith(
            loginStatus: LoginOperationStatus.failure,
            errorMessage: result.error.message,
          ),
        );
    }
  }

  Future<void> _onFormFieldChanged(
    _FormFieldChanged event,
    Emitter<LoginState> emit,
  ) async {
    emit(
      state.copyWith(
        email: event.email,
        password: event.password,
        loginStatus: LoginOperationStatus.initial,
      ),
    );
  }
}
