import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/features/authentication/data/models/user_profile_api_model.dart';

part 'user_api_model.freezed.dart';
part 'user_api_model.g.dart';

@freezed
abstract class UserApiModel with _$UserApiModel {
  const factory UserApiModel({
    required String email,
    required String userType,
    UserProfileApiModel? profile,
    String? avatarBase64,
  }) = _UserApiModel;

  factory UserApiModel.fromJson(Map<String, dynamic> json) =>
      _$UserApiModelFromJson(json);
}

extension UserApiModelD on UserApiModel {
  User toDomain() {
    // Ensure profile exists, otherwise throw a meaningful error or return a fallback
    final p = profile;
    if (p == null) {
      throw Exception("User profile is missing for user: $email");
    }

    // Convert string-based data to Domain-friendly types
    final mappedUserType = UserType.fromCode(userType) ?? UserType.student;
    final mappedGender = Gender.fromString(p.gender);

    DateTime parseDateOnly(String dateStr) {
      final parsed = DateTime.parse(dateStr);
      return DateTime(parsed.year, parsed.month, parsed.day);
    }

    return switch (userType) {
      "S" => User.student(
        email: email,
        userId: p.userId,
        userType: mappedUserType,
        firstName: p.firstName,
        lastName: p.lastName,
        birthDate: parseDateOnly(p.birthDate),
        gender: mappedGender,
        country: p.country,
        termsAccepted: p.termsAccepted,
        termsAcceptedAt: p.termsAcceptedAt, // Added since it was in your model
        createdAt: p.createdAt,
        updatedAt: p.updatedAt,
        avatarBase64: avatarBase64,
      ),
      "T" || _ => User.teacher(
        // "|| _" handles "T" or any unexpected default
        email: email,
        userId: p.userId,
        userType: mappedUserType,
        firstName: p.firstName,
        lastName: p.lastName,
        birthDate: parseDateOnly(p.birthDate),
        gender: mappedGender,
        country: p.country,
        termsAccepted: p.termsAccepted,
        termsAcceptedAt: p.termsAcceptedAt,
        createdAt: p.createdAt,
        updatedAt: p.updatedAt,
        avatarBase64: avatarBase64,
      ),
    };
  }
}
