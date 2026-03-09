import 'dart:io';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/features/authentication/data/models/user_profile_api_model.dart';
import 'package:starry_app/features/authentication/data/repositories/authentication_repository.dart';
import 'package:starry_app/features/authentication/data/services/authentication_api_client.dart';
import 'package:starry_app/features/authentication/domain/model/login_model.dart';
import 'package:starry_app/features/authentication/domain/model/request/login_request.dart';
import 'package:starry_app/features/authentication/data/models/signup_api_model.dart';
import 'package:starry_app/features/authentication/data/models/verification_api_model.dart';
import 'package:starry_app/features/authentication/domain/model/request/user_profile_request.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user_profile.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';

class AuthenticationRepositoryProduction extends AuthenticationRepository {
  final AuthenticationApiClient _services;

  AuthenticationRepositoryProduction({
    required AuthenticationApiClient apiClient,
  }) : _services = apiClient;

  @override
  Future<Result<LoginModel, OperationsError>> login({  
    required LoginRequest signInCredentials,
  }) async {
    final result = await _services.login(signInCredentials);

    switch (result) {
      case Ok():
        final userType = UserType.fromCode(result.value.userType);

        if (userType != null) {
          return Result.ok(
            LoginModel(token: result.value.token, userType: userType),
          );
        }

        return Result.error(
          OperationsError(
            type: ErrorType.badRequest,
            message: "UnAuthorized User",
          ),
        );
      case Error():
        return Result.error(result.error);
    }
  }

  @override
  Future<Result<void, OperationsError>> signup({
    required String email,
    required String password,
  }) async {
    final result = await _services.createAccount(
      CreateAccountApiModel(email: email, password: password),
    );

    switch (result) {
      case Ok():
        return const Result.ok(null);
      case Error():
        return Result.error(result.error);
    }
  }

  @override
  Future<Result<String, OperationsError>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    final result = await _services.verifyOTP(
      VerificationApiModel(email: email, code: otp),
    );

    switch (result) {
      case Ok():
        return Result.ok(result.value.token);
      case Error():
        return Result.error(result.error);
    }
  }

  @override
  Future<Result<void, OperationsError>> requestOtp({
    required String email,
  }) async {
    final result = await _services.requestOTP(email);

    switch (result) {
      case Ok():
        return const Result.ok(null);
      case Error():
        return Result.error(result.error);
    }
  }

  @override
  Future<Result<void, OperationsError>> setupAccount({
    required UserProfileRequest credentials,
  }) async {
    final result = await _services.setupAccount(credentials: credentials);

    switch (result) {
      case Ok():
        return const Result.ok(null);
      case Error():
        return Result.error(result.error);
    }
  }

  @override
  Future<Result<UserProfile, OperationsError>> uploadAvatar({
    File? imageFile,
    String? assetPath,
  }) async {
    final result = await _services.uploadAvatar(imageFile, assetPath);

    switch (result) {
      case Ok():
        return Result.ok(
          UserProfile(
            userId: result.value.userId,
            firstName: result.value.firstName,
            lastName: result.value.lastName,
            birthDate: result.value.parseDateOnly(result.value.birthDate),
            gender: result.value.gender,
            country: result.value.country,
            termsAccepted: result.value.termsAccepted,
            termsAcceptedAt: result.value.termsAcceptedAt,
            createdAt: result.value.createdAt,
            updatedAt: result.value.updatedAt,
          ),
        );
      case Error():
        return Result.error(result.error);
    }
  }
}
