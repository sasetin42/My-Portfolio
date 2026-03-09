abstract class AuthEvent {}

class AppStarted extends AuthEvent {}

class LoggedIn extends AuthEvent {
  final String authToken;

  LoggedIn({required this.authToken});
}

class LoggedOut extends AuthEvent {}
