import 'package:starry_app/app/app_state/domain/entities/user/user_profile.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/features/account/data/repository/user_repository.dart';
import 'package:starry_app/app/app_state/services/user_local_data_source.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/account/domain/models/profile_update_request.dart';

class UserRepositoryDev extends UserRepository {
  final UserLocalDataSource _userLocalDataSource;

  UserRepositoryDev({required UserLocalDataSource userLocalDataSource})
    : _userLocalDataSource = userLocalDataSource;

  @override
  Future<Result<User, OperationsError>> loadUser({
    bool forceRefreshData = false,
    UserType? userType,
  }) async {
    // await Future.delayed(Duration(seconds: 3));
    // // Get cached user from local data source
    final cachedUser = await _userLocalDataSource.getUser();

    // If cache exists and no force refresh, return it
    if (!forceRefreshData && cachedUser != null) {
      return Result.ok(cachedUser);
    }

    Result<User, dynamic> apiResponse;

    if (userType == UserType.teacher) {
      apiResponse = await Future.value(
        Result.ok(
          User.teacher(
            email: 'teacher@example.com',
            userId: '12',
            userType: UserType.teacher,
            firstName: 'John Doe',
            lastName: 'Sanchez',
            birthDate: DateTime.now(),
            gender: Gender.male,
            country: 'PH',
            termsAccepted: true,
            termsAcceptedAt: null,
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        ),
        // Result.error(OperationsError(type: ErrorType.badRequest, message: 'message'))
      );
      switch (apiResponse) {
        case Ok():
          await _userLocalDataSource.saveUser(user: apiResponse.value);
          return Result.ok(apiResponse.value);
        case Error():
          return Result.error(apiResponse.error);
      }
    } else {
      apiResponse = await Future.value(
        Result.ok(
          User.student(
            email: 'johndoe@example.com',
            userId: "1",
            userType: UserType.teacher,
            avatarBase64: 'iVBORw0KGgoAAAANSUhEUgAAAAUA...',
            firstName: "John",
            lastName: 'Doe Reyes',  
            birthDate: DateTime.now(),
            gender: Gender.female,
            country: 'Philippines',
            termsAccepted: true,
            termsAcceptedAt: DateTime.now(),
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        ),
        // Result.error(OperationsError(type: ErrorType.badRequest, message: 'message'))
      );
      switch (apiResponse) {
        case Ok():
          await _userLocalDataSource.saveUser(user: apiResponse.value);
          return Result.ok(apiResponse.value);
        case Error():
          return Result.error(apiResponse.error);
      }
    }
  }

  @override
  Future<Result<UserProfile, OperationsError>> updateUser({required ProfileUpdateRequest request}) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }
  
  @override
  void clear() {
    // TODO: implement clear
    throw UnimplementedError();
  }
  
  @override
  // TODO: implement userStrem
  Stream<User?> get userStrem => throw UnimplementedError();
  
  @override
  void updateLocalUser({User? newUser}) {
    // TODO: implement updateLocalUser
  }
}
