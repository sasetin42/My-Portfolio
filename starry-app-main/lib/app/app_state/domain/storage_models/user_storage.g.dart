// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_storage.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserStorageModel _$UserStorageModelFromJson(Map<String, dynamic> json) =>
    _UserStorageModel(
      user: User.fromJson(json['user'] as Map<String, dynamic>),
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$UserStorageModelToJson(_UserStorageModel instance) =>
    <String, dynamic>{
      'user': instance.user,
      'lastUpdated': instance.lastUpdated.toIso8601String(),
    };
