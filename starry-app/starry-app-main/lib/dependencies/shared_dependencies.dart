import 'package:starry_app/app/app_state/bloc/bloc/authentication_bloc.dart';
import 'package:starry_app/features/account/data/repository/user_repository.dart';
import 'package:starry_app/app/app_state/usecase/restore_session_use_case.dart';
import 'package:starry_app/app/config/env/env.dart';
import 'package:starry_app/app/app_state/services/signup_persistence_service.dart';
import 'package:starry_app/dependencies/dependencies_dev.dart';
import 'package:starry_app/app/app_state/services/hive_config.dart';
import 'package:starry_app/core/network/dio_provider.dart';
import 'package:starry_app/app/app_state/services/secure_storage_service.dart';
import 'package:starry_app/app/app_state/services/user_local_data_source.dart';
import 'package:starry_app/app/app_state/services/auth_session_manager.dart';
import 'package:starry_app/features/about_teacher/data/repository/teacher_repository.dart';
import 'package:starry_app/features/about_teacher/ui/bloc/teacher_bloc.dart';
import 'package:starry_app/features/authentication/data/repositories/authentication_repository.dart';
import 'package:starry_app/features/authentication/ui/login/bloc/login_bloc.dart';
import 'package:starry_app/features/authentication/ui/signup/bloc/signup_bloc.dart';
import 'package:starry_app/features/account/ui/bloc/user_bloc.dart';
import 'package:starry_app/features/course/data/repositories/course_repository.dart';
import 'package:starry_app/features/course/ui/bloc/course_bloc.dart';

Future<void> sharedDependencies() async {
  await HiveConfig.init();
  _registerBlocs();
  _registerNetworkDependencies();
  _registerLocalDataSource();
  _registerUseCases();
}

void _registerUseCases() {
  getit.registerFactory<RestoreSessionUseCase>(
    () => RestoreSessionUseCase(
      authSessionManager: getit<AuthSessionManager>(),
      userRepository: getit<UserRepository>(),
    ),
  );
}

void _registerBlocs() {
  getit.registerLazySingleton<AuthenticationBloc>(
    () => AuthenticationBloc(
      sessionManager: getit<AuthSessionManager>(),
      userLocalDataSource: getit<UserLocalDataSource>(),
    ),
  );
  //User Bloc for handling user events
  getit.registerLazySingleton<UserBloc>(
    () => UserBloc(userRepository: getit<UserRepository>()),
  );
  getit.registerFactory<SignupBloc>(
    () => SignupBloc(
      authSessionManager: getit<AuthSessionManager>(),
      signupPersistenceService: getit<SignupPersistenceService>(),
      authenticationRepository: getit<AuthenticationRepository>(),
    ),
  );
  getit.registerFactory<LoginBloc>(
    () => LoginBloc(
      authenticationRepository: getit<AuthenticationRepository>(),
      secureStorageService: getit<SecureStorageService>(),
    ),
  );
  getit.registerLazySingleton<TeacherBloc>(
    () => TeacherBloc(teacherRepository: getit<TeacherRepository>()),
  );

  ///course bloc
  getit.registerLazySingleton<CourseBloc>(
    () => CourseBloc(courseRepository: getit<CourseRepository>()),
  );
}

///network dependencies
void _registerNetworkDependencies() {
  //dio provider singleton
  getit.registerLazySingleton<DioProvider>(
    () => DioProvider(baseUrl: Env.apiBaseURL),
  );
}

void _registerLocalDataSource() {
  /// for  signup flow authentication - this will preserve the state of the signup flow
  getit.registerLazySingleton<SignupPersistenceService>(
    () => SignupPersistenceService(),
  );

  /// secure storage service - for storing sensitive data
  getit.registerLazySingleton<SecureStorageService>(
    () => SecureStorageService(),
  );

  ///session manager - for handling user token
  getit.registerLazySingleton<AuthSessionManager>(
    () => AuthSessionManager(
      localStorage: getit<SecureStorageService>(),
      dioProvider: getit<DioProvider>(),
    ),
  );

  ///for storing user information/data
  getit.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSource(
      userBoxKey: HiveConfig.userBoxKey,
      userBox: HiveConfig.userBox,
    ),
  );
}
