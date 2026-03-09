// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserEvent()';
}


}

/// @nodoc
class $UserEventCopyWith<$Res>  {
$UserEventCopyWith(UserEvent _, $Res Function(UserEvent) __);
}


/// Adds pattern-matching-related methods to [UserEvent].
extension UserEventPatterns on UserEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoadCacheUser value)?  loadCacheUser,TResult Function( _LoadUserData value)?  loadUserData,TResult Function( _UpdateUserData value)?  updateUserData,TResult Function( _DeleteUserData value)?  deleteUserData,TResult Function( _UserChanged value)?  userChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoadCacheUser() when loadCacheUser != null:
return loadCacheUser(_that);case _LoadUserData() when loadUserData != null:
return loadUserData(_that);case _UpdateUserData() when updateUserData != null:
return updateUserData(_that);case _DeleteUserData() when deleteUserData != null:
return deleteUserData(_that);case _UserChanged() when userChanged != null:
return userChanged(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoadCacheUser value)  loadCacheUser,required TResult Function( _LoadUserData value)  loadUserData,required TResult Function( _UpdateUserData value)  updateUserData,required TResult Function( _DeleteUserData value)  deleteUserData,required TResult Function( _UserChanged value)  userChanged,}){
final _that = this;
switch (_that) {
case _LoadCacheUser():
return loadCacheUser(_that);case _LoadUserData():
return loadUserData(_that);case _UpdateUserData():
return updateUserData(_that);case _DeleteUserData():
return deleteUserData(_that);case _UserChanged():
return userChanged(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoadCacheUser value)?  loadCacheUser,TResult? Function( _LoadUserData value)?  loadUserData,TResult? Function( _UpdateUserData value)?  updateUserData,TResult? Function( _DeleteUserData value)?  deleteUserData,TResult? Function( _UserChanged value)?  userChanged,}){
final _that = this;
switch (_that) {
case _LoadCacheUser() when loadCacheUser != null:
return loadCacheUser(_that);case _LoadUserData() when loadUserData != null:
return loadUserData(_that);case _UpdateUserData() when updateUserData != null:
return updateUserData(_that);case _DeleteUserData() when deleteUserData != null:
return deleteUserData(_that);case _UserChanged() when userChanged != null:
return userChanged(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loadCacheUser,TResult Function( UserType? userType)?  loadUserData,TResult Function( ProfileUpdateRequest request)?  updateUserData,TResult Function()?  deleteUserData,TResult Function( User? user)?  userChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoadCacheUser() when loadCacheUser != null:
return loadCacheUser();case _LoadUserData() when loadUserData != null:
return loadUserData(_that.userType);case _UpdateUserData() when updateUserData != null:
return updateUserData(_that.request);case _DeleteUserData() when deleteUserData != null:
return deleteUserData();case _UserChanged() when userChanged != null:
return userChanged(_that.user);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loadCacheUser,required TResult Function( UserType? userType)  loadUserData,required TResult Function( ProfileUpdateRequest request)  updateUserData,required TResult Function()  deleteUserData,required TResult Function( User? user)  userChanged,}) {final _that = this;
switch (_that) {
case _LoadCacheUser():
return loadCacheUser();case _LoadUserData():
return loadUserData(_that.userType);case _UpdateUserData():
return updateUserData(_that.request);case _DeleteUserData():
return deleteUserData();case _UserChanged():
return userChanged(_that.user);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loadCacheUser,TResult? Function( UserType? userType)?  loadUserData,TResult? Function( ProfileUpdateRequest request)?  updateUserData,TResult? Function()?  deleteUserData,TResult? Function( User? user)?  userChanged,}) {final _that = this;
switch (_that) {
case _LoadCacheUser() when loadCacheUser != null:
return loadCacheUser();case _LoadUserData() when loadUserData != null:
return loadUserData(_that.userType);case _UpdateUserData() when updateUserData != null:
return updateUserData(_that.request);case _DeleteUserData() when deleteUserData != null:
return deleteUserData();case _UserChanged() when userChanged != null:
return userChanged(_that.user);case _:
  return null;

}
}

}

/// @nodoc


class _LoadCacheUser implements UserEvent {
  const _LoadCacheUser();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadCacheUser);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserEvent.loadCacheUser()';
}


}




/// @nodoc


class _LoadUserData implements UserEvent {
  const _LoadUserData({this.userType});
  

 final  UserType? userType;

/// Create a copy of UserEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadUserDataCopyWith<_LoadUserData> get copyWith => __$LoadUserDataCopyWithImpl<_LoadUserData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadUserData&&(identical(other.userType, userType) || other.userType == userType));
}


@override
int get hashCode => Object.hash(runtimeType,userType);

@override
String toString() {
  return 'UserEvent.loadUserData(userType: $userType)';
}


}

/// @nodoc
abstract mixin class _$LoadUserDataCopyWith<$Res> implements $UserEventCopyWith<$Res> {
  factory _$LoadUserDataCopyWith(_LoadUserData value, $Res Function(_LoadUserData) _then) = __$LoadUserDataCopyWithImpl;
@useResult
$Res call({
 UserType? userType
});




}
/// @nodoc
class __$LoadUserDataCopyWithImpl<$Res>
    implements _$LoadUserDataCopyWith<$Res> {
  __$LoadUserDataCopyWithImpl(this._self, this._then);

  final _LoadUserData _self;
  final $Res Function(_LoadUserData) _then;

/// Create a copy of UserEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userType = freezed,}) {
  return _then(_LoadUserData(
userType: freezed == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType?,
  ));
}


}

/// @nodoc


class _UpdateUserData implements UserEvent {
  const _UpdateUserData({required this.request});
  

 final  ProfileUpdateRequest request;

/// Create a copy of UserEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateUserDataCopyWith<_UpdateUserData> get copyWith => __$UpdateUserDataCopyWithImpl<_UpdateUserData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateUserData&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode => Object.hash(runtimeType,request);

@override
String toString() {
  return 'UserEvent.updateUserData(request: $request)';
}


}

/// @nodoc
abstract mixin class _$UpdateUserDataCopyWith<$Res> implements $UserEventCopyWith<$Res> {
  factory _$UpdateUserDataCopyWith(_UpdateUserData value, $Res Function(_UpdateUserData) _then) = __$UpdateUserDataCopyWithImpl;
@useResult
$Res call({
 ProfileUpdateRequest request
});


$ProfileUpdateRequestCopyWith<$Res> get request;

}
/// @nodoc
class __$UpdateUserDataCopyWithImpl<$Res>
    implements _$UpdateUserDataCopyWith<$Res> {
  __$UpdateUserDataCopyWithImpl(this._self, this._then);

  final _UpdateUserData _self;
  final $Res Function(_UpdateUserData) _then;

/// Create a copy of UserEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(_UpdateUserData(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as ProfileUpdateRequest,
  ));
}

/// Create a copy of UserEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileUpdateRequestCopyWith<$Res> get request {
  
  return $ProfileUpdateRequestCopyWith<$Res>(_self.request, (value) {
    return _then(_self.copyWith(request: value));
  });
}
}

/// @nodoc


class _DeleteUserData implements UserEvent {
  const _DeleteUserData();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteUserData);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserEvent.deleteUserData()';
}


}




/// @nodoc


class _UserChanged implements UserEvent {
  const _UserChanged({this.user});
  

 final  User? user;

/// Create a copy of UserEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserChangedCopyWith<_UserChanged> get copyWith => __$UserChangedCopyWithImpl<_UserChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserChanged&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,user);

@override
String toString() {
  return 'UserEvent.userChanged(user: $user)';
}


}

/// @nodoc
abstract mixin class _$UserChangedCopyWith<$Res> implements $UserEventCopyWith<$Res> {
  factory _$UserChangedCopyWith(_UserChanged value, $Res Function(_UserChanged) _then) = __$UserChangedCopyWithImpl;
@useResult
$Res call({
 User? user
});


$UserCopyWith<$Res>? get user;

}
/// @nodoc
class __$UserChangedCopyWithImpl<$Res>
    implements _$UserChangedCopyWith<$Res> {
  __$UserChangedCopyWithImpl(this._self, this._then);

  final _UserChanged _self;
  final $Res Function(_UserChanged) _then;

/// Create a copy of UserEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = freezed,}) {
  return _then(_UserChanged(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}

/// Create a copy of UserEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $UserCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

/// @nodoc
mixin _$UserState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserState()';
}


}

/// @nodoc
class $UserStateCopyWith<$Res>  {
$UserStateCopyWith(UserState _, $Res Function(UserState) __);
}


/// Adds pattern-matching-related methods to [UserState].
extension UserStatePatterns on UserState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UserStateInitial value)?  initial,TResult Function( UserStateLoading value)?  loading,TResult Function( UserStateSuccess value)?  success,TResult Function( UserStateError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UserStateInitial() when initial != null:
return initial(_that);case UserStateLoading() when loading != null:
return loading(_that);case UserStateSuccess() when success != null:
return success(_that);case UserStateError() when error != null:
return error(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UserStateInitial value)  initial,required TResult Function( UserStateLoading value)  loading,required TResult Function( UserStateSuccess value)  success,required TResult Function( UserStateError value)  error,}){
final _that = this;
switch (_that) {
case UserStateInitial():
return initial(_that);case UserStateLoading():
return loading(_that);case UserStateSuccess():
return success(_that);case UserStateError():
return error(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UserStateInitial value)?  initial,TResult? Function( UserStateLoading value)?  loading,TResult? Function( UserStateSuccess value)?  success,TResult? Function( UserStateError value)?  error,}){
final _that = this;
switch (_that) {
case UserStateInitial() when initial != null:
return initial(_that);case UserStateLoading() when loading != null:
return loading(_that);case UserStateSuccess() when success != null:
return success(_that);case UserStateError() when error != null:
return error(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( User? cachedUser)?  loading,TResult Function( User user)?  success,TResult Function( String message,  User? cachedUser)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UserStateInitial() when initial != null:
return initial();case UserStateLoading() when loading != null:
return loading(_that.cachedUser);case UserStateSuccess() when success != null:
return success(_that.user);case UserStateError() when error != null:
return error(_that.message,_that.cachedUser);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( User? cachedUser)  loading,required TResult Function( User user)  success,required TResult Function( String message,  User? cachedUser)  error,}) {final _that = this;
switch (_that) {
case UserStateInitial():
return initial();case UserStateLoading():
return loading(_that.cachedUser);case UserStateSuccess():
return success(_that.user);case UserStateError():
return error(_that.message,_that.cachedUser);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( User? cachedUser)?  loading,TResult? Function( User user)?  success,TResult? Function( String message,  User? cachedUser)?  error,}) {final _that = this;
switch (_that) {
case UserStateInitial() when initial != null:
return initial();case UserStateLoading() when loading != null:
return loading(_that.cachedUser);case UserStateSuccess() when success != null:
return success(_that.user);case UserStateError() when error != null:
return error(_that.message,_that.cachedUser);case _:
  return null;

}
}

}

/// @nodoc


class UserStateInitial implements UserState {
  const UserStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserState.initial()';
}


}




/// @nodoc


class UserStateLoading implements UserState {
  const UserStateLoading({this.cachedUser});
  

 final  User? cachedUser;

/// Create a copy of UserState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserStateLoadingCopyWith<UserStateLoading> get copyWith => _$UserStateLoadingCopyWithImpl<UserStateLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserStateLoading&&(identical(other.cachedUser, cachedUser) || other.cachedUser == cachedUser));
}


@override
int get hashCode => Object.hash(runtimeType,cachedUser);

@override
String toString() {
  return 'UserState.loading(cachedUser: $cachedUser)';
}


}

/// @nodoc
abstract mixin class $UserStateLoadingCopyWith<$Res> implements $UserStateCopyWith<$Res> {
  factory $UserStateLoadingCopyWith(UserStateLoading value, $Res Function(UserStateLoading) _then) = _$UserStateLoadingCopyWithImpl;
@useResult
$Res call({
 User? cachedUser
});


$UserCopyWith<$Res>? get cachedUser;

}
/// @nodoc
class _$UserStateLoadingCopyWithImpl<$Res>
    implements $UserStateLoadingCopyWith<$Res> {
  _$UserStateLoadingCopyWithImpl(this._self, this._then);

  final UserStateLoading _self;
  final $Res Function(UserStateLoading) _then;

/// Create a copy of UserState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? cachedUser = freezed,}) {
  return _then(UserStateLoading(
cachedUser: freezed == cachedUser ? _self.cachedUser : cachedUser // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}

/// Create a copy of UserState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res>? get cachedUser {
    if (_self.cachedUser == null) {
    return null;
  }

  return $UserCopyWith<$Res>(_self.cachedUser!, (value) {
    return _then(_self.copyWith(cachedUser: value));
  });
}
}

/// @nodoc


class UserStateSuccess implements UserState {
  const UserStateSuccess({required this.user});
  

 final  User user;

/// Create a copy of UserState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserStateSuccessCopyWith<UserStateSuccess> get copyWith => _$UserStateSuccessCopyWithImpl<UserStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserStateSuccess&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,user);

@override
String toString() {
  return 'UserState.success(user: $user)';
}


}

/// @nodoc
abstract mixin class $UserStateSuccessCopyWith<$Res> implements $UserStateCopyWith<$Res> {
  factory $UserStateSuccessCopyWith(UserStateSuccess value, $Res Function(UserStateSuccess) _then) = _$UserStateSuccessCopyWithImpl;
@useResult
$Res call({
 User user
});


$UserCopyWith<$Res> get user;

}
/// @nodoc
class _$UserStateSuccessCopyWithImpl<$Res>
    implements $UserStateSuccessCopyWith<$Res> {
  _$UserStateSuccessCopyWithImpl(this._self, this._then);

  final UserStateSuccess _self;
  final $Res Function(UserStateSuccess) _then;

/// Create a copy of UserState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(UserStateSuccess(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User,
  ));
}

/// Create a copy of UserState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get user {
  
  return $UserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

/// @nodoc


class UserStateError implements UserState {
  const UserStateError({required this.message, this.cachedUser});
  

 final  String message;
 final  User? cachedUser;

/// Create a copy of UserState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserStateErrorCopyWith<UserStateError> get copyWith => _$UserStateErrorCopyWithImpl<UserStateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserStateError&&(identical(other.message, message) || other.message == message)&&(identical(other.cachedUser, cachedUser) || other.cachedUser == cachedUser));
}


@override
int get hashCode => Object.hash(runtimeType,message,cachedUser);

@override
String toString() {
  return 'UserState.error(message: $message, cachedUser: $cachedUser)';
}


}

/// @nodoc
abstract mixin class $UserStateErrorCopyWith<$Res> implements $UserStateCopyWith<$Res> {
  factory $UserStateErrorCopyWith(UserStateError value, $Res Function(UserStateError) _then) = _$UserStateErrorCopyWithImpl;
@useResult
$Res call({
 String message, User? cachedUser
});


$UserCopyWith<$Res>? get cachedUser;

}
/// @nodoc
class _$UserStateErrorCopyWithImpl<$Res>
    implements $UserStateErrorCopyWith<$Res> {
  _$UserStateErrorCopyWithImpl(this._self, this._then);

  final UserStateError _self;
  final $Res Function(UserStateError) _then;

/// Create a copy of UserState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? cachedUser = freezed,}) {
  return _then(UserStateError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,cachedUser: freezed == cachedUser ? _self.cachedUser : cachedUser // ignore: cast_nullable_to_non_nullable
as User?,
  ));
}

/// Create a copy of UserState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res>? get cachedUser {
    if (_self.cachedUser == null) {
    return null;
  }

  return $UserCopyWith<$Res>(_self.cachedUser!, (value) {
    return _then(_self.copyWith(cachedUser: value));
  });
}
}

// dart format on
