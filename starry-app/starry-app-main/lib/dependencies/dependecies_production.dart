import 'package:starry_app/features/about_teacher/data/repository/teacher_repository.dart';
import 'package:starry_app/features/about_teacher/data/repository/teacher_repository_dev.dart';
import 'package:starry_app/features/about_teacher/data/services/teacher_api_client.dart';
import 'package:starry_app/features/about_teacher/data/services/teacher_api_client_dev.dart';
import 'package:starry_app/features/account/data/repository/user_repository.dart';
import 'package:starry_app/dependencies/dependencies_dev.dart';
import 'package:starry_app/dependencies/shared_dependencies.dart';
import 'package:starry_app/features/authentication/data/repositories/authentication_repository.dart';
import 'package:starry_app/features/authentication/data/repositories/authentication_repository_production.dart';
import 'package:starry_app/features/account/data/repository/user_repository_production.dart';
import 'package:starry_app/features/authentication/data/services/authentication_api_client.dart';
import 'package:starry_app/features/authentication/data/services/authentication_api_client_production.dart';
import 'package:starry_app/core/network/dio_provider.dart';
import 'package:starry_app/features/account/data/services/user_api_client.dart';
import 'package:starry_app/features/account/data/services/user_api_client_production.dart';
import 'package:starry_app/app/app_state/services/user_local_data_source.dart';
import 'package:starry_app/features/course/data/repositories/course_repository.dart';
import 'package:starry_app/features/course/data/repositories/course_repository_dev.dart';
import 'package:starry_app/features/course/data/services/course_api_client.dart';
import 'package:starry_app/features/course/data/services/course_api_client_dev.dart';

Future<void> setupDependenciesProduction() async {
  await sharedDependencies();

  ///authentication services - Api Client
  getit.registerLazySingleton<AuthenticationApiClient>(
    () => AuthenticationApiClientProduction(getit<DioProvider>().dio),
  );

  //authentication repository
  getit.registerLazySingleton<AuthenticationRepository>(
    () => AuthenticationRepositoryProduction(
      apiClient: getit<AuthenticationApiClient>(),
    ),
  );

  ///User Services Api Client
  getit.registerLazySingleton<UserApiClient>(
    () => UserApiClientProduction(dio: getit<DioProvider>().dio),
  );

  ///UserRepository
  getit.registerLazySingleton<UserRepository>(
    () => UserRepositoryProduction(
      userApiClient: getit<UserApiClient>(),
      userLocalDataSource: getit<UserLocalDataSource>(),
    ),
  );


  ////////UnImplemented
  ///course api client
  getit.registerLazySingleton<CourseApiClient>(() => CourseApiClientDev());
  ///course repository
  getit.registerLazySingleton<CourseRepository>(
    () => CourseRepositoryDev(courseApiClient: getit<CourseApiClient>()),
  );
  ///teacher feature
  getit.registerLazySingleton<TeacherApiClient>(() => TeacherApiClientDev());
  
  getit.registerLazySingleton<TeacherRepository>(
    () => TeacherRepositoryDev(teacherApiClient: getit<TeacherApiClient>()),
  );
}
