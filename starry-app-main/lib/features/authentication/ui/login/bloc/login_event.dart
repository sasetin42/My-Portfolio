part of 'login_bloc.dart';

@freezed
abstract class LoginEvent with _$LoginEvent {
  const factory LoginEvent.requested({
    required String email, 
    required String password
  }) = _LoginRequested;
  const factory LoginEvent.formFieldChanged({
    String? email,
    String? password
  }) = _FormFieldChanged;
}