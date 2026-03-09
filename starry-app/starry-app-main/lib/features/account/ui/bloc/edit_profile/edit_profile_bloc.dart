import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user_profile.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/account/data/repository/user_repository.dart';
import 'package:starry_app/features/account/domain/models/profile_update_request.dart';

part 'edit_profile_event.dart';
part 'edit_profile_state.dart';
part 'edit_profile_bloc.freezed.dart';

class EditProfileBloc extends Bloc<EditProfileEvent, EditProfileState> {
  final UserRepository _userRepository;

  EditProfileBloc(User user, {required UserRepository userRepository})
    : _userRepository = userRepository,
      super(EditProfileState(originalUser: user, editedUser: user)) {
    on<_FirstNameChanged>(_onFirstNameChanged);
    on<_LastNameChanged>(_onLastNameChanged);
    on<_BirthdayChanged>(_onBirthdayChanged);
    on<_GenderChanged>(_onGenderChanged);
    on<_CountryChanged>(_onCountryChanged);
    on<_SubmitProfile>(_onSubmitProfile);
  }

  Future<void> _onFirstNameChanged(
    _FirstNameChanged event,
    Emitter<EditProfileState> emit,
  ) async {
    emit(
      state.copyWith(
        editedUser: state.editedUser.copyWith(firstName: event.firstName),
      ),
    );
  }

  Future<void> _onLastNameChanged(
    _LastNameChanged event,
    Emitter<EditProfileState> emit,
  ) async {
    emit(
      state.copyWith(
        editedUser: state.editedUser.copyWith(lastName: event.lastName),
      ),
    );
  }

  Future<void> _onBirthdayChanged(
    _BirthdayChanged event,
    Emitter<EditProfileState> emit,
  ) async {
    emit(
      state.copyWith(
        editedUser: state.editedUser.copyWith(birthDate: event.birthDay),
      ),
    );
  }

  Future<void> _onGenderChanged(
    _GenderChanged event,
    Emitter<EditProfileState> emit,
  ) async {
    emit(
      state.copyWith(
        editedUser: state.editedUser.copyWith(gender: event.gender),
      ),
    );
  }

  Future<void> _onCountryChanged(
    _CountryChanged event,
    Emitter<EditProfileState> emit,
  ) async {
    emit(
      state.copyWith(
        editedUser: state.editedUser.copyWith(country: event.country),
      ),
    );
  }

  Future<void> _onSubmitProfile(
    _SubmitProfile event,
    Emitter<EditProfileState> emit,
  ) async {
    final birthDay = state.editedUser.birthDate;
    final birthdayString = DateFormat('yyyy-MM-dd').format(birthDay);

    final request = ProfileUpdateRequest(
      firstName: state.editedUser.firstName,
      lastName: state.editedUser.lastName,
      birthDate: birthdayString,
      country: state.editedUser.country,
      termsAccepted: state.editedUser.termsAccepted,
    );

    // emit(state.)

    final result = await _userRepository.updateUser(request: request); 

    switch (result) {
      case Ok<UserProfile, OperationsError>():
        // TODO: Handle this case.  
        throw UnimplementedError();
      case Error<UserProfile, OperationsError>():
        // TODO: Handle this case.
        throw UnimplementedError();
    }

  }
}
