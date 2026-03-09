import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starry_app/app/app_state/bloc/bloc/authentication_bloc.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/app/routing/teacher_routes.dart';
import 'package:starry_app/dependencies/dependencies_dev.dart';
import 'package:starry_app/app/routing/auth_router.dart';
import 'package:starry_app/app/routing/on_boarding_router.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/app/routing/student_router.dart';
import 'package:starry_app/app/routing/teacher_router.dart';
import 'package:starry_app/features/authentication/ui/signup/bloc/signup_bloc.dart';

// final routerRefresh = ValueNotifier(0);

final authBloc = getit<AuthenticationBloc>();
final routerRefresh = GoRouterRefreshStream(authBloc.stream);

GoRouter router(GlobalKey<NavigatorState> key) => GoRouter(
  initialLocation: OnBoardingRoutes.splash,
  navigatorKey: key,
  refreshListenable: routerRefresh,
  debugLogDiagnostics: true,
  redirect: (context, state) {
    final authState = authBloc.state;
    final location = state.matchedLocation;
    // debugPrint('REDIRECT → $authState @ ${state.uri.path}');

    return authState.maybeWhen(
      unknown: () => null,
      unAuthenticated: () {
        if (!location.startsWith(AuthenticationRoutes.auth) &&
            !location.startsWith(OnBoardingRoutes.onBoarding)) {
          return OnBoardingRoutes.authChoice;
        }
        return null;
      },
      authenticated: (userType) {
        if (location.startsWith(AuthenticationRoutes.auth) ||
            location.startsWith(OnBoardingRoutes.onBoarding) ||
            location == OnBoardingRoutes.splash) {
          return userType == UserType.teacher
              ? TeacherRoutes.dashboard
              : StudentRoutes.home;
        }

        return null;
      },
      incompleteSignup: (flow, oldSignupState) {
        if (oldSignupState != null) {
          switch (oldSignupState.currentFlow) {
            case SignupFlow.setupAccount:
              return AuthenticationRoutes.setupAccountRoutesHelper(
                oldSignupState.email,
              );
            case SignupFlow.uploadAvatar:
              return AuthenticationRoutes.avatarSelection;
            default:
          }
        }
        return null;
      },
      orElse: () => null,
    );

    // if (redirectPath != null) {
    //   return redirectPath;
    // }

    // return null;
  },
  routes: [
    ...onBoardingRouter,
    ...authRouter,
    ...studentRouter,
    ...teacherRouter,
  ],
);

// /// Bridges a Stream (Bloc) to GoRouter's refreshListenable
// class GoRouterRefreshStream extends ChangeNotifier {
//   GoRouterRefreshStream(Stream<dynamic> stream) {
//     _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
//   }

//   late final StreamSubscription<dynamic> _subscription;

//   @override
//   void dispose() {
//     _subscription.cancel();
//     super.dispose();
//   }
// }

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    _subscription = stream.asBroadcastStream().listen((_) {
      // Only notify GoRouter to redirect if the splash gate is open
      if (isEnabled) {
        notifyListeners();
      }
    });
  }

  late final StreamSubscription<dynamic> _subscription;

  // Keep this false initially to "lock" the splash screen
  bool isEnabled = false;

  // Make this public so SplashScreen can trigger the final redirect
  @override
  void notifyListeners() {
    super.notifyListeners();
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
