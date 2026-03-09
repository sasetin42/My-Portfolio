part of 'course_bloc.dart';

@freezed
abstract class CourseState with _$CourseState {
  const factory CourseState({
    @Default([]) List<Course> allCourses,
    @Default(OperationStatus.initial) OperationStatus statusAllCourses,
    String? errorMessage,
  }) = _CourseState;

  factory CourseState.initial() => const CourseState();

  factory CourseState.fromJson(Map<String, dynamic> json) =>
      _$CourseStateFromJson(json);
}

extension CourseStateX on CourseState {
  List<Course> get availableClasses => allCourses
      .where(
        (e) =>
            e.schedule.isNotEmpty &&
            e.schedule.any((element) => element != null),
      )
      .toList();

  double countCourseByLevel(CourseLevel level) =>
      allCourses.where((e) => e.level == level).length.toDouble();
}
