part of 'authentication_bloc.dart';

@freezed
class AuthenticationState with _$AuthenticationState {
  const factory AuthenticationState.unknown() = _Unknown;
  const factory AuthenticationState.authenticated({required UserType userType}) = _Authenticated;
  const factory AuthenticationState.unAuthenticated() = _UnAuthenticated;
  const factory AuthenticationState.incompleteSignup({required SignupFlow flow, SignupState? oldSignupState}) = _IncompleteSignup;
}
