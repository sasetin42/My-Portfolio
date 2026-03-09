import 'package:get_it/get_it.dart';
import 'package:starry_app/features/account/data/repository/user_repository.dart';
import 'package:starry_app/dependencies/shared_dependencies.dart';
import 'package:starry_app/features/about_teacher/data/repository/teacher_repository.dart';
import 'package:starry_app/features/about_teacher/data/repository/teacher_repository_dev.dart';
import 'package:starry_app/features/about_teacher/data/services/teacher_api_client.dart';
import 'package:starry_app/features/about_teacher/data/services/teacher_api_client_dev.dart';
import 'package:starry_app/features/authentication/data/repositories/authentication_repository.dart';
import 'package:starry_app/features/authentication/data/repositories/authentication_repository_dev.dart';
import 'package:starry_app/features/account/data/repository/user_repository_dev.dart';
import 'package:starry_app/app/app_state/services/user_local_data_source.dart';
import 'package:starry_app/features/course/data/repositories/course_repository.dart';
import 'package:starry_app/features/course/data/repositories/course_repository_dev.dart';
import 'package:starry_app/features/course/data/services/course_api_client.dart';
import 'package:starry_app/features/course/data/services/course_api_client_dev.dart';

final getit = GetIt.instance;

Future<void> setupDependenciesDev() async {
  await sharedDependencies();

  //User Repository
  getit.registerLazySingleton<UserRepository>(
    () => UserRepositoryDev(
      userLocalDataSource: getit<UserLocalDataSource>(),
    ),
  );

  ///authentication repository dev
  getit.registerLazySingleton<AuthenticationRepository>(
    () => AuthenticationRepositoryDev(),
  );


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
