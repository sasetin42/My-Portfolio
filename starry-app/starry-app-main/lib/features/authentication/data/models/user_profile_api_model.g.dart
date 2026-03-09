// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfileApiModel _$UserProfileApiModelFromJson(Map<String, dynamic> json) =>
    _UserProfileApiModel(
      userId: json['userId'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      birthDate: json['birthDate'] as String,
      gender: json['gender'] as String,
      country: json['country'] as String,
      termsAccepted: json['termsAccepted'] as bool,
      termsAcceptedAt: DateTime.parse(json['termsAcceptedAt'] as String),
      avatarKey: json['avatarKey'] as String?,
      avatarUpdatedAt: json['avatarUpdatedAt'] == null
          ? null
          : DateTime.parse(json['avatarUpdatedAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$UserProfileApiModelToJson(
  _UserProfileApiModel instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'birthDate': instance.birthDate,
  'gender': instance.gender,
  'country': instance.country,
  'termsAccepted': instance.termsAccepted,
  'termsAcceptedAt': instance.termsAcceptedAt.toIso8601String(),
  'avatarKey': instance.avatarKey,
  'avatarUpdatedAt': instance.avatarUpdatedAt?.toIso8601String(),
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
