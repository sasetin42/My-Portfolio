part of 'user_bloc.dart';


// State
@freezed
sealed class UserState with _$UserState {
  const factory UserState.initial() = UserStateInitial;
  const factory UserState.loading({User? cachedUser}) = UserStateLoading;
  const factory UserState.success({required User user}) = UserStateSuccess;
  const factory UserState.error({required String message, User? cachedUser}) = UserStateError;
}


// @freezed
// abstract class UserState with _$UserState {
//   const factory UserState({
//     @JsonKey(includeFromJson: false, includeToJson: false)
//     @Default(OperationStatus.initial)
//     OperationStatus operationStatus,
//     User? user,
//     @JsonKey(includeFromJson: false, includeToJson: false) String? errorMessage,
//   }) = _UserState;

//   factory UserState.initial() => const UserState();

//   // factory UserState.fromJson(Map<String, dynamic> json) =>
//   //     _$UserStateFromJson(json);
// }

// extension UserStateDisplay on UserState {
//   bool get isLoading => operationStatus == OperationStatus.loading;
//   bool get isSuccess => operationStatus == OperationStatus.success;
//   bool get isError => operationStatus == OperationStatus.failure;
//   bool get hasUser => user != null;

//   bool get isInitialLoading => isLoading && !hasUser;
//   bool get isRefreshing => isLoading && hasUser;

//   // T fold<T>({
//   //   required T Function() onLoading,
//   //   required T Function(User user) onData,
//   //   required T Function(String message) onError,
//   //   required T Function() onEmpty,
//   // }) {
//   //   if (operationStatus == OperationStatus.loading && user == null) {
//   //     return onLoading();
//   //   }
//   //   if (operationStatus == OperationStatus.failure) {
//   //     return onError(errorMessage ?? 'Unknown error');
//   //   }
//   //   if (user != null) {
//   //     return onData(user!);
//   //   }
//   //   return onEmpty();
//   // }

//   T maybeWhen<T>({
//     T Function()? onLoading,
//     T Function(User user)? onSuccess,
//     T Function(String message)? onError,
//     required T Function() orElse,
//   }) {
//     if (isLoading) {
//       return onLoading?.call() ?? orElse();
//     }
//     if (isError) {
//       return onError?.call(errorMessage ?? 'Unknown error') ?? orElse();
//     }
//     if (hasUser) {
//       return onSuccess?.call(user!) ?? orElse();
//     }
//     return orElse();
//   }
// }
