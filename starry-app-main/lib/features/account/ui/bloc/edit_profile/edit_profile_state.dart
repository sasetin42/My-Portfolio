part of 'edit_profile_bloc.dart';

@freezed
abstract class EditProfileState with _$EditProfileState {
  const EditProfileState._();

  const factory EditProfileState({
    required User originalUser, 
    required User editedUser,
    @Default(OperationStatus.initial) OperationStatus status,
    String? errorMessage,
  }) = _EditProfileState;

  bool get isDirty => originalUser != editedUser;
}


