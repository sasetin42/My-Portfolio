import 'package:starry_app/app/app_state/bloc/bloc/authentication_bloc.dart';
import 'package:starry_app/features/account/data/repository/user_repository.dart';
import 'package:starry_app/app/app_state/services/auth_session_manager.dart';
import 'package:starry_app/app/app_state/services/signup_persistence_service.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/dependencies/dependencies_dev.dart';

class RestoreSessionUseCase {
  final AuthSessionManager authSessionManager;
  final UserRepository userRepository;

  RestoreSessionUseCase({
    required this.authSessionManager,
    required this.userRepository,
  });

  Future<AuthenticationState> call() async {
    try {
      final signupPersistence = getit<SignupPersistenceService>();
      final signupOldState = await signupPersistence.getSavedSignupState();

      if (signupOldState != null) {
        return AuthenticationState.incompleteSignup(
          flow: signupOldState.currentFlow,
          oldSignupState: signupOldState,
        );
      }

      final session = await authSessionManager.getSession().timeout(
        const Duration(seconds: 5),
      );

      if (session != null) {
        return AuthenticationState.authenticated(userType: session.userType);
      }

      return const AuthenticationState.unAuthenticated();
    } catch (e) {
      appLogger.w(e);
      return const AuthenticationState.unAuthenticated();
    }
  }
}
