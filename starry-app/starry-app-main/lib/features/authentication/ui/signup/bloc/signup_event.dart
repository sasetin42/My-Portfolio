part of 'signup_bloc.dart';

@freezed
class SignupEvent with _$SignupEvent {
  const factory SignupEvent.createAccount(String email, String password) =
      _CreateAccount;
  const factory SignupEvent.createAccountTextFieldChanged() =
      _CreateAccountTextFieldChanged;
  const factory SignupEvent.otpVerify({
    required String otp,
    required String email,
  }) = _OtpSubmitted;

  const factory SignupEvent.otpResendRequested({required String email}) = _ResendOtp;
  const factory SignupEvent.setupAccount() =
      _SetupAccount;
  const factory SignupEvent.uploadAvatar(
    {File? imageFile,
    String? assetPath,}
  ) = _UploadAvatar;

  const factory SignupEvent.formFieldChanged({
    String? firstName,
    String? lastName,
    String? email,
    String? country,
    String? gender,
    bool? isTermsAccepted,
    int? birthDay,
    int? birthMonth,
    int? birthYear,
  }) = _FormFieldChanged;


  const factory SignupEvent.checkRestoreAuthToken() = _CheckRestoredAuthToken;
  const factory SignupEvent.otpTextFieldChanged() = _OtpTextFieldChanged;
  const factory SignupEvent.clearSignupFlow() = _ClearSignupFlow;
  const factory SignupEvent.resetFlowStatus(
   { required SignupFlow flowToReset}
  ) = _ResetFlowStatus;
}
