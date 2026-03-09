// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Teacher _$TeacherFromJson(Map<String, dynamic> json) => _Teacher(
  email: json['email'] as String,
  userId: json['userId'] as String,
  userType: $enumDecode(_$UserTypeEnumMap, json['userType']),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  birthDate: DateTime.parse(json['birthDate'] as String),
  gender: $enumDecode(_$GenderEnumMap, json['gender']),
  country: json['country'] as String,
  termsAccepted: json['termsAccepted'] as bool,
  termsAcceptedAt: json['termsAcceptedAt'] == null
      ? null
      : DateTime.parse(json['termsAcceptedAt'] as String),
  avatarKey: json['avatarKey'] as String?,
  avatarUpdatedAt: json['avatarUpdatedAt'] == null
      ? null
      : DateTime.parse(json['avatarUpdatedAt'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  avatarBase64: json['avatarBase64'] as String?,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$TeacherToJson(_Teacher instance) => <String, dynamic>{
  'email': instance.email,
  'userId': instance.userId,
  'userType': _$UserTypeEnumMap[instance.userType]!,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'birthDate': instance.birthDate.toIso8601String(),
  'gender': _$GenderEnumMap[instance.gender]!,
  'country': instance.country,
  'termsAccepted': instance.termsAccepted,
  'termsAcceptedAt': instance.termsAcceptedAt?.toIso8601String(),
  'avatarKey': instance.avatarKey,
  'avatarUpdatedAt': instance.avatarUpdatedAt?.toIso8601String(),
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'avatarBase64': instance.avatarBase64,
  'runtimeType': instance.$type,
};

const _$UserTypeEnumMap = {
  UserType.student: 'student',
  UserType.teacher: 'teacher',
};

const _$GenderEnumMap = {Gender.male: 'male', Gender.female: 'female'};

_Student _$StudentFromJson(Map<String, dynamic> json) => _Student(
  email: json['email'] as String,
  userId: json['userId'] as String,
  userType: $enumDecode(_$UserTypeEnumMap, json['userType']),
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  birthDate: DateTime.parse(json['birthDate'] as String),
  gender: $enumDecode(_$GenderEnumMap, json['gender']),
  country: json['country'] as String,
  termsAccepted: json['termsAccepted'] as bool,
  termsAcceptedAt: json['termsAcceptedAt'] == null
      ? null
      : DateTime.parse(json['termsAcceptedAt'] as String),
  avatarKey: json['avatarKey'] as String?,
  avatarUpdatedAt: json['avatarUpdatedAt'] == null
      ? null
      : DateTime.parse(json['avatarUpdatedAt'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  avatarBase64: json['avatarBase64'] as String?,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$StudentToJson(_Student instance) => <String, dynamic>{
  'email': instance.email,
  'userId': instance.userId,
  'userType': _$UserTypeEnumMap[instance.userType]!,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'birthDate': instance.birthDate.toIso8601String(),
  'gender': _$GenderEnumMap[instance.gender]!,
  'country': instance.country,
  'termsAccepted': instance.termsAccepted,
  'termsAcceptedAt': instance.termsAcceptedAt?.toIso8601String(),
  'avatarKey': instance.avatarKey,
  'avatarUpdatedAt': instance.avatarUpdatedAt?.toIso8601String(),
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'avatarBase64': instance.avatarBase64,
  'runtimeType': instance.$type,
};
