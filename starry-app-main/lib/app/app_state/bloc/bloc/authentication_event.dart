part of 'authentication_bloc.dart';

@freezed
class AuthenticationEvent with _$AuthenticationEvent {
  const factory AuthenticationEvent.appStarted() = _AppStarted;
  const factory AuthenticationEvent.userLoggedIn({
    required String token,
    required UserType userType,
  }) = _UserLoggedIn;
  const factory AuthenticationEvent.userLoggedOut() = _UserLoggedOut;
}
