import 'package:starry_app/features/account/domain/models/profile_update_request.dart';
import 'package:starry_app/features/authentication/data/models/user_api_model.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/authentication/data/models/user_profile_api_model.dart';

abstract class UserApiClient {
  Future<Result<UserApiModel, OperationsError>> getProfile();
  Future<Result<UserProfileApiModel, OperationsError>> updateProfile(ProfileUpdateRequest updatedData);
}