// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_bloc.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignupState _$SignupStateFromJson(Map<String, dynamic> json) => _SignupState(
  currentFlow:
      $enumDecodeNullable(_$SignupFlowEnumMap, json['currentFlow']) ??
      SignupFlow.createAccount,
  email: json['email'] as String? ?? "",
  userType:
      $enumDecodeNullable(_$UserTypeEnumMap, json['userType']) ??
      UserType.student,
  gender: json['gender'] as String?,
  firstName: json['firstName'] as String? ?? "",
  lastName: json['lastName'] as String? ?? "",
  birthMonth: (json['birthMonth'] as num?)?.toInt(),
  birthDay: (json['birthDay'] as num?)?.toInt(),
  birthYear: (json['birthYear'] as num?)?.toInt(),
  isTermsAccepted: json['isTermsAccepted'] as bool?,
  country: json['country'] as String?,
  createAccountStatus:
      $enumDecodeNullable(
        _$OperationStatusEnumMap,
        json['createAccountStatus'],
      ) ??
      OperationStatus.initial,
  requestResendOtpStatus:
      $enumDecodeNullable(
        _$OperationStatusEnumMap,
        json['requestResendOtpStatus'],
      ) ??
      OperationStatus.initial,
  verifyOtpStatus:
      $enumDecodeNullable(_$OperationStatusEnumMap, json['verifyOtpStatus']) ??
      OperationStatus.initial,
  setupAccountStatus:
      $enumDecodeNullable(
        _$OperationStatusEnumMap,
        json['setupAccountStatus'],
      ) ??
      OperationStatus.initial,
  uploadAvatarStatus:
      $enumDecodeNullable(
        _$OperationStatusEnumMap,
        json['uploadAvatarStatus'],
      ) ??
      OperationStatus.initial,
  successMessage: json['successMessage'] as String?,
  verifyOtpError: json['verifyOtpError'] as String?,
  errorMessage: json['errorMessage'] as String?,
  errorResendOtp: json['errorResendOtp'] as String?,
);

Map<String, dynamic> _$SignupStateToJson(
  _SignupState instance,
) => <String, dynamic>{
  'currentFlow': _$SignupFlowEnumMap[instance.currentFlow]!,
  'email': instance.email,
  'userType': _$UserTypeEnumMap[instance.userType]!,
  'gender': instance.gender,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'birthMonth': instance.birthMonth,
  'birthDay': instance.birthDay,
  'birthYear': instance.birthYear,
  'isTermsAccepted': instance.isTermsAccepted,
  'country': instance.country,
  'createAccountStatus':
      _$OperationStatusEnumMap[instance.createAccountStatus]!,
  'requestResendOtpStatus':
      _$OperationStatusEnumMap[instance.requestResendOtpStatus]!,
  'verifyOtpStatus': _$OperationStatusEnumMap[instance.verifyOtpStatus]!,
  'setupAccountStatus': _$OperationStatusEnumMap[instance.setupAccountStatus]!,
  'uploadAvatarStatus': _$OperationStatusEnumMap[instance.uploadAvatarStatus]!,
  'successMessage': instance.successMessage,
  'verifyOtpError': instance.verifyOtpError,
  'errorMessage': instance.errorMessage,
  'errorResendOtp': instance.errorResendOtp,
};

const _$SignupFlowEnumMap = {
  SignupFlow.createAccount: 'createAccount',
  SignupFlow.otpVerify: 'otpVerify',
  SignupFlow.setupAccount: 'setupAccount',
  SignupFlow.uploadAvatar: 'uploadAvatar',
  SignupFlow.completed: 'completed',
};

const _$UserTypeEnumMap = {
  UserType.student: 'student',
  UserType.teacher: 'teacher',
};

const _$OperationStatusEnumMap = {
  OperationStatus.initial: 'initial',
  OperationStatus.loading: 'loading',
  OperationStatus.success: 'success',
  OperationStatus.failure: 'failure',
};
