// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'teacher_bloc.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeacherState _$TeacherStateFromJson(Map<String, dynamic> json) =>
    _TeacherState(
      allTeachers:
          (json['allTeachers'] as List<dynamic>?)
              ?.map((e) => Teacher.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      statusAllTeacher:
          $enumDecodeNullable(
            _$OperationStatusEnumMap,
            json['statusAllTeacher'],
          ) ??
          OperationStatus.initial,
      errorMessage: json['errorMessage'] as String?,
    );

Map<String, dynamic> _$TeacherStateToJson(_TeacherState instance) =>
    <String, dynamic>{
      'allTeachers': instance.allTeachers,
      'statusAllTeacher': _$OperationStatusEnumMap[instance.statusAllTeacher]!,
      'errorMessage': instance.errorMessage,
    };

const _$OperationStatusEnumMap = {
  OperationStatus.initial: 'initial',
  OperationStatus.loading: 'loading',
  OperationStatus.success: 'success',
  OperationStatus.failure: 'failure',
};
