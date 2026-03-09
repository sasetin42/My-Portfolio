// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserApiModel _$UserApiModelFromJson(Map<String, dynamic> json) =>
    _UserApiModel(
      email: json['email'] as String,
      userType: json['userType'] as String,
      profile: json['profile'] == null
          ? null
          : UserProfileApiModel.fromJson(
              json['profile'] as Map<String, dynamic>,
            ),
      avatarBase64: json['avatarBase64'] as String?,
    );

Map<String, dynamic> _$UserApiModelToJson(_UserApiModel instance) =>
    <String, dynamic>{
      'email': instance.email,
      'userType': instance.userType,
      'profile': instance.profile,
      'avatarBase64': instance.avatarBase64,
    };
