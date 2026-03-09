
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:starry_app/app.dart';
import 'package:starry_app/app/app_state/bloc/bloc/authentication_bloc.dart';
import 'package:starry_app/app/config/env/env.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/core/utils/bloc_observer.dart';
import 'package:starry_app/dependencies/dependencies_dev.dart';
import 'package:starry_app/dependencies/inject_dependencies.dart';
import 'package:starry_app/features/about_teacher/ui/bloc/teacher_bloc.dart';
import 'package:starry_app/features/account/ui/bloc/user_bloc.dart';
import 'package:starry_app/features/course/ui/bloc/course_bloc.dart';

Future<void> bootstrap(DevelopmentStatus status) async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  await injectDependencies(devStatus: status);
  final rootNavigatorKey = GlobalKey<NavigatorState>();
  final authBloc = getit<AuthenticationBloc>();
  authBloc.add(const AuthenticationEvent.appStarted());
  debugPrint('appStarted');
  appLogger.i(Env.apiBaseURL);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getit<UserBloc>()),
        BlocProvider.value(value: getit<AuthenticationBloc>()),
        BlocProvider.value(value: getit<CourseBloc>()),
        BlocProvider.value(value: getit<TeacherBloc>()),
      ],
      child: MyApp(rootNavigatorKey: rootNavigatorKey),
    ),
  );
}