import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user_profile.dart';

part 'user_profile_api_model.freezed.dart';
part 'user_profile_api_model.g.dart';

@freezed
abstract class UserProfileApiModel with _$UserProfileApiModel {
  const factory UserProfileApiModel({
    required String userId,
    required String firstName,
    required String lastName,
    required String birthDate,
    required String gender,
    required String country,
    required bool termsAccepted,
    required DateTime termsAcceptedAt,
    String? avatarKey,
    DateTime? avatarUpdatedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _UserProfileApiModel;

  factory UserProfileApiModel.fromJson(Map<String, dynamic> json) =>
      _$UserProfileApiModelFromJson(json);
}

extension UserProfileApiModelX on UserProfileApiModel {
  DateTime parseDateOnly(String dateStr) {
    final parsed = DateTime.parse(dateStr);
    return DateTime(parsed.year, parsed.month, parsed.day);
  }

  UserProfile toUserProfile() {
    return UserProfile(
      userId: userId,
      firstName: firstName,
      lastName: lastName,
      birthDate: parseDateOnly(birthDate),
      gender: gender,
      country: country,
      termsAccepted: termsAccepted,
      termsAcceptedAt: termsAcceptedAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

// class UserProfileRequest {
//   final String firstName;
//   final String lastName;
//   final DateTime birthDate;
//   final String gender;
//   final String country;
//   final String email;
//   final bool termsAccepted;

//   UserProfileRequest({
//     required this.firstName,
//     required this.lastName,
//     required this.birthDate,
//     required this.gender,
//     required this.country,
//     required this.email,
//     required this.termsAccepted,
//   });

//   Map<String, dynamic> toJson() => {
//     'firstName': firstName,
//     'lastName': lastName,
//     'birthMonth': birthDate.month,
//     'birthDay': birthDate.day,
//     'birthYear': birthDate.year,
//     'gender': gender,
//     'country': country,
//     'email': country,
//     'termsAccepted': termsAccepted,
//   };

//   @override
//   String toString() {
//     return 'UserProfileRequest('
//         'firstName: $firstName, '
//         'lastName: $lastName, '
//         'birthDate: $birthDate, '
//         'gender: $gender, '
//         'country: $country, '
//         'email: $email, '
//         'termsAccepted: $termsAccepted'
//         ')';
//   }
// }
