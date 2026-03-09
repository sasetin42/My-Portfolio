import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user_profile.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/features/account/data/repository/user_repository.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/features/account/data/services/user_api_client.dart';
import 'package:starry_app/app/app_state/services/user_local_data_source.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/account/domain/models/profile_update_request.dart';
import 'package:starry_app/features/authentication/data/models/user_api_model.dart';
import 'package:starry_app/features/authentication/data/models/user_profile_api_model.dart';

class UserRepositoryProduction extends UserRepository {
  final UserApiClient _userApiClient;
  final UserLocalDataSource _userLocalDataSource;
  final _userSubject = BehaviorSubject<User?>.seeded(null);

  UserRepositoryProduction({
    required UserApiClient userApiClient,
    required UserLocalDataSource userLocalDataSource,
  }) : _userApiClient = userApiClient,
       _userLocalDataSource = userLocalDataSource;

  @override
  Stream<User?> get userStrem => _userSubject.stream;

  @override
  Future<Result<User, OperationsError>> loadUser({
    bool forceRefreshData = false,
    UserType? userType,
  }) async {
    final cachedUser = await _userLocalDataSource.getUser();

    if (!forceRefreshData && cachedUser != null) {
      appLogger.i("restore cached user");
      _userSubject.add(cachedUser);
      debugPrint("restore cached user");
      return Result.ok(cachedUser);
    }

    final result = await _userApiClient.getProfile();

    switch (result) {
      case Ok():
        final user = result.value.toDomain();
        await _userLocalDataSource.saveUser(user: user);
        _userSubject.add(user);
        return Result.ok(user);

      case Error():
        _userSubject.addError(result.error);
        return Result.error(result.error);
    }
  }

  @override
  Future<Result<UserProfile, OperationsError>> updateUser({
    required ProfileUpdateRequest request,
  }) async {
    final updateProfile = await _userApiClient.updateProfile(request);

    switch (updateProfile) {
      case Ok<UserProfileApiModel, OperationsError>():
        final UserProfile userProfile = updateProfile.value.toUserProfile();
        return Result.ok(userProfile);
      case Error<UserProfileApiModel, OperationsError>():
        return Result.error(updateProfile.error);
    }
  }
}
