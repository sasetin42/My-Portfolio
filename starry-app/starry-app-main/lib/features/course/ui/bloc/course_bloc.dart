import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/app/app_state/domain/entities/course/course.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/course/data/repositories/course_repository.dart';

part 'course_event.dart';
part 'course_state.dart';
part 'course_bloc.freezed.dart';
part 'course_bloc.g.dart';

class CourseBloc extends Bloc<CourseEvent, CourseState> {
  final CourseRepository _courseRepository;

  CourseBloc({required CourseRepository courseRepository})
    : _courseRepository = courseRepository,
      super(CourseState.initial()) {
    on<_GetAllCourses>(_onGetAllCourses);

   
  }

  Future<void> _onGetAllCourses(
    _GetAllCourses event,
    Emitter<CourseState> emit,
  ) async {
    emit(state.copyWith(statusAllCourses: OperationStatus.loading));
    final result = await _courseRepository.getAllCourses();

    switch (result) {
      case Ok():
        appLogger.i(result.value);
        emit(
          state.copyWith(
            allCourses: result.value,
            statusAllCourses: OperationStatus.success,
          ),
        );
      case Error():
        emit(
          state.copyWith(
            statusAllCourses: OperationStatus.failure,
            errorMessage: result.error.message,
          ),
        );
    }
  }
}
