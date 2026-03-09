// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_bloc.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CourseState _$CourseStateFromJson(Map<String, dynamic> json) => _CourseState(
  allCourses:
      (json['allCourses'] as List<dynamic>?)
          ?.map((e) => Course.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  statusAllCourses:
      $enumDecodeNullable(_$OperationStatusEnumMap, json['statusAllCourses']) ??
      OperationStatus.initial,
  errorMessage: json['errorMessage'] as String?,
);

Map<String, dynamic> _$CourseStateToJson(_CourseState instance) =>
    <String, dynamic>{
      'allCourses': instance.allCourses,
      'statusAllCourses': _$OperationStatusEnumMap[instance.statusAllCourses]!,
      'errorMessage': instance.errorMessage,
    };

const _$OperationStatusEnumMap = {
  OperationStatus.initial: 'initial',
  OperationStatus.loading: 'loading',
  OperationStatus.success: 'success',
  OperationStatus.failure: 'failure',
};
