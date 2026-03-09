// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginApiModel _$LoginApiModelFromJson(Map<String, dynamic> json) =>
    _LoginApiModel(
      token: json['token'] as String,
      userType: json['userType'] as String,
    );

Map<String, dynamic> _$LoginApiModelToJson(_LoginApiModel instance) =>
    <String, dynamic>{'token': instance.token, 'userType': instance.userType};
