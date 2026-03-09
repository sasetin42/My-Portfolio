part of 'teacher_bloc.dart';


@freezed
abstract class TeacherState with _$TeacherState {
  const factory TeacherState({
    @Default([]) List<Teacher> allTeachers,
    @Default(OperationStatus.initial) OperationStatus statusAllTeacher,
    String? errorMessage
  }) = _TeacherState;


  factory TeacherState.initial() => const TeacherState();

  factory TeacherState.fromJson(Map<String,dynamic> json) => _$TeacherStateFromJson(json);
}
