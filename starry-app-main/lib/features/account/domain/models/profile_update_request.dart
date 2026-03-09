import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_update_request.freezed.dart';
part 'profile_update_request.g.dart';


@freezed
abstract class ProfileUpdateRequest with  _$ProfileUpdateRequest{
  const factory ProfileUpdateRequest({
    required String firstName,
    required String lastName,  
    required String birthDate,
    required String country,
    required bool termsAccepted,
  }) = _ProfileUpdateRequest;

  factory ProfileUpdateRequest.fromJson(Map<String, dynamic> json) => _$ProfileUpdateRequestFromJson(json);
  
}
  