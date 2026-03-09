part of 'user_bloc.dart';

@freezed
sealed class UserEvent with _$UserEvent{

  const factory UserEvent.loadCacheUser() = _LoadCacheUser;
  const factory UserEvent.loadUserData({UserType? userType}) = _LoadUserData;
  const factory UserEvent.deleteUserData() = _DeleteUserData;
  const factory UserEvent.userChanged({ User? user}) = _UserChanged;
 }

