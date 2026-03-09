part of 'signup_bloc.dart';

enum SignupFlow {
  createAccount,
  otpVerify,
  setupAccount,
  uploadAvatar,
  completed,
}



@freezed
abstract class SignupState with _$SignupState {
  const factory SignupState({
    @Default(SignupFlow.createAccount) SignupFlow currentFlow,
    @Default("") String email,

    @JsonKey(includeFromJson: false, includeToJson: false) String? authToken,
    @Default(UserType.student) UserType userType,

    String? gender,
    @Default("") String firstName,
    @Default("") String lastName,
    int? birthMonth,
    int? birthDay,
    int? birthYear,
    bool? isTermsAccepted,
    String? country,

    @Default(OperationStatus.initial) OperationStatus createAccountStatus,
    @Default(OperationStatus.initial) OperationStatus requestResendOtpStatus,
    @Default(OperationStatus.initial) OperationStatus verifyOtpStatus,
    @Default(OperationStatus.initial) OperationStatus setupAccountStatus,
    @Default(OperationStatus.initial) OperationStatus uploadAvatarStatus,

    String? successMessage,
    String? verifyOtpError,
    String? errorMessage,
    String? errorResendOtp,
  }) = _SignupState;

  factory SignupState.fromJson(Map<String, dynamic> json) =>
      _$SignupStateFromJson(json);

  factory SignupState.initial() => const SignupState();
}

extension SignupStateX on SignupState {
  bool get isCreateAccountLoading =>
      createAccountStatus == OperationStatus.loading;
  bool get isRequestResendLoading =>
      requestResendOtpStatus == OperationStatus.loading;
  bool get isVerifyOtpLoading => verifyOtpStatus == OperationStatus.loading;
  bool get isSetupAccountLoading =>
      setupAccountStatus == OperationStatus.loading;
  bool get isUploadAvatarLoading =>
      uploadAvatarStatus == OperationStatus.loading;

  bool get isFormValid =>
      firstName.isNotEmpty &&
      lastName.isNotEmpty &&
      email.contains('@') &&
      (country != null) &&
      (isTermsAccepted ?? false) &&
      gender != null &&
      birthDay != null &&
      birthMonth != null &&
      birthYear != null;
}
