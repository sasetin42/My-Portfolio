// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_teacher_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ItemTeacherModel _$ItemTeacherModelFromJson(Map<String, dynamic> json) =>
    _ItemTeacherModel(
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      birthDate: json['birthDate'] as String,
      country: json['country'] as String,
      termsAccepted: json['termsAccepted'] as bool,
    );

Map<String, dynamic> _$ItemTeacherModelToJson(_ItemTeacherModel instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'birthDate': instance.birthDate,
      'country': instance.country,
      'termsAccepted': instance.termsAccepted,
    };
