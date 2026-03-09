import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starry_app/app/app_state/domain/enums/enums.dart';
import 'package:starry_app/features/account/data/repository/user_repository.dart';
import 'package:starry_app/core/logger/logger.dart';
import 'package:starry_app/core/utils/result.dart';
import 'package:starry_app/app/app_state/domain/entities/user/user.dart';
import 'package:starry_app/features/account/domain/models/profile_update_request.dart';

part 'user_event.dart';
part 'user_state.dart';
part 'user_bloc.freezed.dart';
// part 'user_bloc.g.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository _userRepository;
  late StreamSubscription _subscription;

  UserBloc({required UserRepository userRepository})
    : _userRepository = userRepository,

      super(const UserState.initial()) {
    on<_LoadCacheUser>(_onLoadCacheUser);
    on<_LoadUserData>(_onLoadUserData);
    on<_DeleteUserData>(_onDeleteUserData);
    on<_UserChanged>(_onUserChanged);

    // add(LoadUserData());
    _subscription = _userRepository.userStrem.listen(
      (user) => add(UserEvent.userChanged(user: user)),
      onError: (error) => appLogger.w("userStream error: $error"),
    );
  }

  Future<void> _onUserChanged(
    _UserChanged event,
    Emitter<UserState> emit,
  ) async {
    if (event.user != null) {
      emit(UserState.success(user: event.user!));
    } else {
      emit(const UserState.initial());
    }
  }

  Future<void> _onLoadCacheUser(
    _LoadCacheUser event,
    Emitter<UserState> emit,
  ) async {}

  Future<void> _onLoadUserData(
    _LoadUserData event,
    Emitter<UserState> emit,
  ) async {
    // Extract cached user from current state for refresh UX
    final cachedUser = switch (state) {
      UserStateSuccess(:final user) => user,
      _ => null,
    };

    appLogger.i("On load user data executing");
    emit(UserState.loading(cachedUser: cachedUser));

    final result = await _userRepository.loadUser(
      // forceRefreshData: false,
      userType: event.userType,
    );

    if (result case Error()) {
      appLogger.e("Load user error: ${result.error.message}");
      emit(
        UserState.error(message: result.error.message, cachedUser: cachedUser),
      );
    }

    // switch (result) {
    //   case Ok():
    //     appLogger.i("Load user success");
    //   // emit(UserState.success(user: result.value));
    //   case Error():
    //     appLogger.e("Load user error: ${result.error.message}");
    //     emit(
    //       UserState.error(
    //         message: result.error.message,
    //         cachedUser: cachedUser,
    //       ),
    //     );
    // }
  }



  Future<void> _onDeleteUserData(
    _DeleteUserData event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserState.initial());
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
