import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_profile_request.freezed.dart';
part 'user_profile_request.g.dart';

@freezed
abstract class UserProfileRequest with _$UserProfileRequest {
  const factory UserProfileRequest({
    required String firstName,
    required String lastName,
    required DateTime birthDate,
    required String gender,
    required String country,
    required String email,
    required bool termsAccepted,
  }) = _UserProfileRequest;


    factory UserProfileRequest.fromJson(Map<String, dynamic> json) =>
      _$UserProfileRequestFromJson(json);

}
