// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfileRequest _$UserProfileRequestFromJson(Map<String, dynamic> json) =>
    _UserProfileRequest(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      birthDate: DateTime.parse(json['birthDate'] as String),
      gender: json['gender'] as String,
      country: json['country'] as String,
      email: json['email'] as String,
      termsAccepted: json['termsAccepted'] as bool,
    );

Map<String, dynamic> _$UserProfileRequestToJson(_UserProfileRequest instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'birthDate': instance.birthDate.toIso8601String(),
      'gender': instance.gender,
      'country': instance.country,
      'email': instance.email,
      'termsAccepted': instance.termsAccepted,
    };
