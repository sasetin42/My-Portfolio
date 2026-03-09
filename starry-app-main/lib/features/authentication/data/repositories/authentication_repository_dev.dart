import 'dart:io';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/features/authentication/data/repositories/authentication_repository.dart';
import 'package:starry_app/features/authentication/domain/model/login_model.dart';
import 'package:starry_app/features/authentication/domain/model/request/login_request.dart';
import 'package:starry_app/features/authentication/domain/model/request/user_profile_request.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user_profile.dart';
import 'package:starry_app/core/errors/error.dart';
import 'package:starry_app/core/utils/result.dart';

class AuthenticationRepositoryDev extends AuthenticationRepository {

  @override
  Future<Result<LoginModel, OperationsError>> login({
    required LoginRequest signInCredentials,
  }) async {
    await Future.delayed(const Duration(seconds: 3));

    if (signInCredentials.email == "student@") {
      return Future.value(
        const Result.ok(LoginModel(token: "fakeToken", userType: UserType.student)),
      );
    } else if (signInCredentials.email == "teacher@") {
      return Future.value(
        const Result.ok(LoginModel(token: "fakeToken", userType: UserType.teacher)),
      );
    } else {
      return Future.value(
        const Result.ok(LoginModel(token: "fakeToken", userType: UserType.teacher)),
      );
    }
  }

  @override
  Future<Result<void, OperationsError>> signup({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 3));
    appLogger.i('email: $email, password: $password');
    return Future.value(const Result.ok(null));
    // return Future.value(
    //   Result.error(
    //     OperationsError(type: ErrorType.badRequest, message: 'Error Signup'),
    //   ),
    // );
  }

  @override
  Future<Result<String, OperationsError>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    appLogger.i('email: $email, otp: $otp');
    await Future.delayed(const Duration(seconds: 3));
    return Future.value(const Result.ok('fakeTokennnnn'));

    // return Future.value(
    //   Result.error(
    //     OperationsError(type: ErrorType.badRequest, message: 'Incorrect Otp'),
    //   ),
    // );
  }

  @override
  Future<Result<void, OperationsError>> requestOtp({
    required String email,
  }) async {
    appLogger.i('Reuest OTP: $email');
    await Future.delayed(const Duration(seconds: 3));
    return Future.value(const Result.ok(null));
    // return Future.value(
    //   Result.error(
    //     OperationsError(type: ErrorType.badRequest, message: 'Incorrect Otp'),
    //   ),
    // );
  }

  @override
  Future<Result<void, OperationsError>> setupAccount({
    required UserProfileRequest credentials,
  }) async {
    appLogger.i('Setup Account details: ${credentials.toString()}');
    await Future.delayed(const Duration(seconds: 3));
    return Future.value(const Result.ok(null));
    // return Future.value(
    //   Result.error(
    //     OperationsError(type: ErrorType.badRequest, message: 'Incorrect Otp'),
    //   ),
    // );
  }

  @override
  Future<Result<UserProfile, OperationsError>> uploadAvatar({
    File? imageFile,
    String? assetPath,
  }) async {
    final fakeApiResponse = UserProfile(
      userId: 'user_12345',
      firstName: 'Jane',
      lastName: 'Doe',
      birthDate: DateTime(1995, 7, 20),
      gender: 'Female',
      country: 'USA',
      termsAccepted: true,
      termsAcceptedAt: DateTime.now().subtract(
        const Duration(days: 365),
      ), // accepted a year ago
      avatarKey: 'avatar_12345.png',
      avatarUpdatedAt: DateTime.now().subtract(
        const Duration(days: 30),
      ), // updated a month ago
      createdAt: DateTime.now().subtract(
        const Duration(days: 400),
      ), // created ~1 year ago
      updatedAt: DateTime.now(),
    );

    appLogger.i('Upload Avatar: $assetPath');

    await Future.delayed(const Duration(seconds: 3));
    return Future.value(Result.ok(fakeApiResponse));
    // return Future.value(
    //   Result.error(
    //     OperationsError(type: ErrorType.badRequest, message: 'Incorrect Otp'),
    //   ),
    // );
  }
}
