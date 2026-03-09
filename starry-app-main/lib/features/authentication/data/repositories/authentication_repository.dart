import 'dart:io';

import 'package:starry_app/features/authentication/domain/model/login_model.dart';
import 'package:starry_app/features/authentication/domain/model/request/login_request.dart';
import 'package:starry_app/features/authentication/domain/model/request/user_profile_request.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user_profile.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';

abstract class AuthenticationRepository {

  Future<Result<LoginModel, OperationsError>> login({required LoginRequest signInCredentials});

  Future<Result<void, OperationsError>> signup({required String email, required String password});

  Future<Result<String, OperationsError>> verifyOtp({required String email, required String otp});
  
  Future<Result<void, OperationsError>> requestOtp({required String email});

  Future<Result<void, OperationsError>> setupAccount({required UserProfileRequest credentials});
  
  Future<Result<UserProfile, OperationsError>> uploadAvatar({File? imageFile, String? assetPath});
}