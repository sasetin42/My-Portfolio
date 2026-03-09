import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/features/authentication/data/models/user_profile_api_model.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
abstract class UserProfile with _$UserProfile {
  const UserProfile._();

  const factory UserProfile({
    required String userId,
    required String firstName,
    required String lastName,
    required DateTime birthDate,
    required String gender,
    required String country,
    required bool termsAccepted,
    required DateTime termsAcceptedAt,
    String? avatarKey,
    DateTime? avatarUpdatedAt,    
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);

  factory UserProfile.fromApiModel(UserProfileApiModel apiModel) {
    return UserProfile(
      userId: apiModel.userId,
      firstName: apiModel.firstName,
      lastName: apiModel.lastName,
      birthDate: apiModel.parseDateOnly(apiModel.birthDate),
      gender: apiModel.gender,
      country: apiModel.country,
      termsAccepted: apiModel.termsAccepted,
      termsAcceptedAt: apiModel.termsAcceptedAt, 
      createdAt: apiModel.createdAt,
      updatedAt: apiModel.updatedAt,
    );
  }
}