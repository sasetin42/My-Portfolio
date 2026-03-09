part of 'login_bloc.dart';


enum LoginOperationStatus{
  initial, loading, success, failure
}

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    String? email, 
    String? password,
    @Default(UserType.student) UserType userType,
    @JsonKey(includeToJson: false, includeFromJson: false) String? authToken,
    @Default(LoginOperationStatus.initial) LoginOperationStatus loginStatus, 
    String? errorMessage
  }) = _LoginState;

  factory LoginState.fromJson(Map<String, dynamic> json) => _$LoginStateFromJson(json);

  factory LoginState.initial() => const LoginState();
}
