import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/app/app_state/domain/entities/teacher/teacher.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/about_teacher/data/repository/teacher_repository.dart';

part 'teacher_event.dart';
part 'teacher_state.dart';
part 'teacher_bloc.freezed.dart';
part 'teacher_bloc.g.dart';

class TeacherBloc extends Bloc<TeacherEvent, TeacherState> {
  final TeacherRepository _teacherRepository;

  TeacherBloc({required TeacherRepository teacherRepository})
    : _teacherRepository = teacherRepository,
      super(TeacherState.initial()) {
    on<_GetAllTeacher>(_onGetAllTeacher);
  }

  Future<void> _onGetAllTeacher(
    _GetAllTeacher event,
    Emitter<TeacherState> emit,
  ) async {
    final result = await _teacherRepository.getAllTeacher();

    emit(state.copyWith(statusAllTeacher: OperationStatus.loading));

    switch (result) {
      case Ok():
        emit(
          state.copyWith(
            allTeachers: result.value,
            statusAllTeacher: OperationStatus.success,
          ),
        );
      case Error():
        emit(
          state.copyWith(
            statusAllTeacher: OperationStatus.failure,
            errorMessage: result.error.message,
          ),
        );
    }
  }
}
