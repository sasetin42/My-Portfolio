// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => _UserProfile(
  userId: json['userId'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  birthDate: DateTime.parse(json['birthDate'] as String),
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

Map<String, dynamic> _$UserProfileToJson(_UserProfile instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'birthDate': instance.birthDate.toIso8601String(),
      'gender': instance.gender,
      'country': instance.country,
      'termsAccepted': instance.termsAccepted,
      'termsAcceptedAt': instance.termsAcceptedAt.toIso8601String(),
      'avatarKey': instance.avatarKey,
      'avatarUpdatedAt': instance.avatarUpdatedAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
