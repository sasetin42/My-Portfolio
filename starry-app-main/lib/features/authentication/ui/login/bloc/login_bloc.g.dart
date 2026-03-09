// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_bloc.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginState _$LoginStateFromJson(Map<String, dynamic> json) => _LoginState(
  email: json['email'] as String?,
  password: json['password'] as String?,
  userType:
      $enumDecodeNullable(_$UserTypeEnumMap, json['userType']) ??
      UserType.student,
  loginStatus:
      $enumDecodeNullable(_$LoginOperationStatusEnumMap, json['loginStatus']) ??
      LoginOperationStatus.initial,
  errorMessage: json['errorMessage'] as String?,
);

Map<String, dynamic> _$LoginStateToJson(_LoginState instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'userType': _$UserTypeEnumMap[instance.userType]!,
      'loginStatus': _$LoginOperationStatusEnumMap[instance.loginStatus]!,
      'errorMessage': instance.errorMessage,
    };

const _$UserTypeEnumMap = {
  UserType.student: 'student',
  UserType.teacher: 'teacher',
};

const _$LoginOperationStatusEnumMap = {
  LoginOperationStatus.initial: 'initial',
  LoginOperationStatus.loading: 'loading',
  LoginOperationStatus.success: 'success',
  LoginOperationStatus.failure: 'failure',
};
