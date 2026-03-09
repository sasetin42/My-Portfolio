import 'package:go_router/go_router.dart';
import 'package:starry_app/app/routing/routes.dart';
import 'package:starry_app/app/ui/splash_screen.dart';
import 'package:starry_app/features/authentication/ui/role_selection/get_started_screen.dart';
import 'package:starry_app/features/authentication/ui/role_selection/auth_choice_screen.dart';
import 'package:starry_app/core/themes/transitions.dart';

final List<RouteBase> onBoardingRouter = [
  GoRoute(
    path: OnBoardingRoutes.splash,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        durationMilliseconds: 300,
        child: const SplashScreen(),
      );
    },
  ),
  GoRoute(
    path: OnBoardingRoutes.getStarted,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        durationMilliseconds: 300,
        child: const GetStartedScreen(),
      );
    },
  ),
  GoRoute(
    path: OnBoardingRoutes.authChoice,
    pageBuilder: (context, state) {
      return AppTransitions.buildPageWithSlideTransition(
        context: context,
        state: state,
        durationMilliseconds: 300,
        child: const AuthChoiceScreen(),
      );
    },
  ),
];
