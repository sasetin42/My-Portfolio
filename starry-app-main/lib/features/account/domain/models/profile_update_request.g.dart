// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileUpdateRequest _$ProfileUpdateRequestFromJson(
  Map<String, dynamic> json,
) => _ProfileUpdateRequest(
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  birthDate: json['birthDate'] as String,
  country: json['country'] as String,
  termsAccepted: json['termsAccepted'] as bool,
);

Map<String, dynamic> _$ProfileUpdateRequestToJson(
  _ProfileUpdateRequest instance,
) => <String, dynamic>{
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'birthDate': instance.birthDate,
  'country': instance.country,
  'termsAccepted': instance.termsAccepted,
};
