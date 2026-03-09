import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/dependencies/dependencies_dev.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/features/authentication/ui/signup/avatar_selection_screen.dart';
import 'package:starry_app/features/authentication/ui/login/login_screen_student.dart';
import 'package:starry_app/features/authentication/ui/signup/signup_screen_student.dart';
import 'package:starry_app/features/authentication/ui/role_selection/role_selection_screen.dart';
import 'package:starry_app/features/authentication/ui/signup/setup_account_screen_bloc.dart';
import 'package:starry_app/features/authentication/ui/signup/terms_and_condition_screen.dart';
import 'package:starry_app/features/authentication/ui/signup/bloc/signup_bloc.dart';
import 'package:starry_app/features/authentication/ui/signup/otp_screen.dart';
import 'package:starry_app/features/authentication/ui/signup/welcome_screen.dart';
import 'package:starry_app/core/themes/transitions.dart';

final List<RouteBase> authRouter = [
  GoRoute(
    name: 'role',
    path: AuthenticationRoutes.roles,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        durationMilliseconds: 300,
        child: const RoleSelectionScreen(),
      );
    },
  ),

  GoRoute(
    path: AuthenticationRoutes.login,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        durationMilliseconds: 300,
        child: const LoginScreenStudent(),
      );
    },  
  ),
    

  GoRoute(
    path: AuthenticationRoutes.loginTeacher,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        durationMilliseconds: 300,
        child: const LoginScreenStudent(),
      );
    },
  ),

  ShellRoute(
    builder: (context, state, child) => BlocProvider(
      create: (context) => getit<SignupBloc>(),
      child: child,
    ),
    routes: [
      ///Singup Screen
      GoRoute(
        name: 'SignUp',
        path: AuthenticationRoutes.signup,
        pageBuilder: (context, state) {
          return AppTransitions.buildPageWithSlideTransition(
            context: context,
            state: state,
            durationMilliseconds: 300,
            child: const SignupScreenStudent(),
          );
        },
      ),
      GoRoute(
        name: 'verifyOtp',
        path: AuthenticationRoutes.verifyEmail,

        pageBuilder: (context, state) {
          final email = state.pathParameters['email'];
          return AppTransitions.buildPageWithSlideTransition(
            context: context,
            state: state,
            durationMilliseconds: 300,
            child: OtpScreen(email: email!),
          );
        },
      ),
      GoRoute(
        name: 'setupAccount',
        path: AuthenticationRoutes.setupAccount,

        pageBuilder: (context, state) {
          final email = state.pathParameters['email'];
          return AppTransitions.buildPageWithSlideTransition(
            context: context,
            state: state,
            durationMilliseconds: 300,
            child: SetupAccountScreenBloc(email: email!),
          );
        },
      ),
      GoRoute(
        name: 'termsAndCondition',
        path: AuthenticationRoutes.termsAndCondition,
        pageBuilder: (context, state) {
          return AppTransitions.buildPageWithSlideTransition(
            context: context,
            state: state,
            durationMilliseconds: 300,
            child: const TermsAndConditionScreenBloc(),
          );
        },
      ),
      GoRoute(
        name: 'welcome',
        path: AuthenticationRoutes.welcome,
        pageBuilder: (context, state) {
          return AppTransitions.buildPageWithSlideTransition(
            context: context,
            state: state,
            durationMilliseconds: 300,
            child:  const WelcomeScreenBloc(),
          );
        },
      ),
      GoRoute(
        name: 'uploadAvatar',
        path: AuthenticationRoutes.avatarSelection,
        pageBuilder: (context, state) {
          return AppTransitions.buildPageWithSlideTransition(
            context: context,
            state: state,
            durationMilliseconds: 300,
            child:  const AvatarSelectionScreenBloc(),
          );
        },
      ),
    ],
  ),

];
