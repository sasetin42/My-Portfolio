part of 'edit_profile_bloc.dart';

@freezed
class EditProfileEvent with _$EditProfileEvent {
  const factory EditProfileEvent.firstNameChanged({required String firstName}) = _FirstNameChanged;
  const factory EditProfileEvent.lastNameChanged({required String lastName}) = _LastNameChanged;
  const factory EditProfileEvent.birthdayChanged({required DateTime birthDay}) = _BirthdayChanged;
  const factory EditProfileEvent.genderChanged({required Gender gender}) = _GenderChanged;
  const factory EditProfileEvent.countryChanged({required String country}) = _CountryChanged;
  const factory EditProfileEvent.submitProfile() = _SubmitProfile;
}