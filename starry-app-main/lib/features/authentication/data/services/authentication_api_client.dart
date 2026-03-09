import 'dart:io';

import 'package:starry_app/features/authentication/data/models/login_api_model.dart';
import 'package:starry_app/features/authentication/domain/model/request/login_request.dart';
import 'package:starry_app/features/authentication/data/models/signup_api_model.dart';
import 'package:starry_app/features/authentication/data/models/verification_api_model.dart';
import 'package:starry_app/features/authentication/domain/model/request/user_profile_request.dart';
import 'package:starry_app/features/authentication/data/models/user_profile_api_model.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';

abstract class AuthenticationApiClient {
  Future<Result<LoginApiModel, OperationsError>> login(
    LoginRequest credentials,
  );

  Future<Result<void, OperationsError>> createAccount(
    CreateAccountApiModel data,
  );
  Future<Result<void, OperationsError>> requestOTP(String email);
  Future<Result<UserProfileApiModel, OperationsError>> setupAccount({
    required UserProfileRequest credentials,
  });
  Future<Result<UserProfileApiModel, OperationsError>> uploadAvatar(
    File? imageFile,
    String? assetPath,
  );

  Future<Result<VerificationApiModelResponse, OperationsError>>
  verifyOTP(VerificationApiModel request);

  Future<Result<void, OperationsError>> resetPassword({
    required String email,
    required String token,
    required String newPassword,
  });
  
  Future<Result<void, OperationsError>> forgotPassword({
    required String email,
    required String redirectUrl,
  });

  Future<Result<void, OperationsError>> logout();
}
