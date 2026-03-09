import 'package:starry_app/app/app_state/domain/entities/user/user.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user_profile.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/features/account/domain/models/profile_update_request.dart';

abstract class UserRepository { 
  Stream<User?> get userStrem;

  Future<Result<User,OperationsError>> loadUser({bool forceRefreshData = false ,UserType? userType});
  Future<Result<UserProfile,OperationsError>> updateUser({required ProfileUpdateRequest request});
}
