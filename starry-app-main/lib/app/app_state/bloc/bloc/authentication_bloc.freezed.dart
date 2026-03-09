// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'authentication_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthenticationEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthenticationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthenticationEvent()';
}


}

/// @nodoc
class $AuthenticationEventCopyWith<$Res>  {
$AuthenticationEventCopyWith(AuthenticationEvent _, $Res Function(AuthenticationEvent) __);
}


/// Adds pattern-matching-related methods to [AuthenticationEvent].
extension AuthenticationEventPatterns on AuthenticationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _AppStarted value)?  appStarted,TResult Function( _UserLoggedIn value)?  userLoggedIn,TResult Function( _UserLoggedOut value)?  userLoggedOut,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppStarted() when appStarted != null:
return appStarted(_that);case _UserLoggedIn() when userLoggedIn != null:
return userLoggedIn(_that);case _UserLoggedOut() when userLoggedOut != null:
return userLoggedOut(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _AppStarted value)  appStarted,required TResult Function( _UserLoggedIn value)  userLoggedIn,required TResult Function( _UserLoggedOut value)  userLoggedOut,}){
final _that = this;
switch (_that) {
case _AppStarted():
return appStarted(_that);case _UserLoggedIn():
return userLoggedIn(_that);case _UserLoggedOut():
return userLoggedOut(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _AppStarted value)?  appStarted,TResult? Function( _UserLoggedIn value)?  userLoggedIn,TResult? Function( _UserLoggedOut value)?  userLoggedOut,}){
final _that = this;
switch (_that) {
case _AppStarted() when appStarted != null:
return appStarted(_that);case _UserLoggedIn() when userLoggedIn != null:
return userLoggedIn(_that);case _UserLoggedOut() when userLoggedOut != null:
return userLoggedOut(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  appStarted,TResult Function( String token,  UserType userType)?  userLoggedIn,TResult Function()?  userLoggedOut,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppStarted() when appStarted != null:
return appStarted();case _UserLoggedIn() when userLoggedIn != null:
return userLoggedIn(_that.token,_that.userType);case _UserLoggedOut() when userLoggedOut != null:
return userLoggedOut();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  appStarted,required TResult Function( String token,  UserType userType)  userLoggedIn,required TResult Function()  userLoggedOut,}) {final _that = this;
switch (_that) {
case _AppStarted():
return appStarted();case _UserLoggedIn():
return userLoggedIn(_that.token,_that.userType);case _UserLoggedOut():
return userLoggedOut();case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  appStarted,TResult? Function( String token,  UserType userType)?  userLoggedIn,TResult? Function()?  userLoggedOut,}) {final _that = this;
switch (_that) {
case _AppStarted() when appStarted != null:
return appStarted();case _UserLoggedIn() when userLoggedIn != null:
return userLoggedIn(_that.token,_that.userType);case _UserLoggedOut() when userLoggedOut != null:
return userLoggedOut();case _:
  return null;

}
}

}

/// @nodoc


class _AppStarted implements AuthenticationEvent {
  const _AppStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthenticationEvent.appStarted()';
}


}




/// @nodoc


class _UserLoggedIn implements AuthenticationEvent {
  const _UserLoggedIn({required this.token, required this.userType});
  

 final  String token;
 final  UserType userType;

/// Create a copy of AuthenticationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserLoggedInCopyWith<_UserLoggedIn> get copyWith => __$UserLoggedInCopyWithImpl<_UserLoggedIn>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserLoggedIn&&(identical(other.token, token) || other.token == token)&&(identical(other.userType, userType) || other.userType == userType));
}


@override
int get hashCode => Object.hash(runtimeType,token,userType);

@override
String toString() {
  return 'AuthenticationEvent.userLoggedIn(token: $token, userType: $userType)';
}


}

/// @nodoc
abstract mixin class _$UserLoggedInCopyWith<$Res> implements $AuthenticationEventCopyWith<$Res> {
  factory _$UserLoggedInCopyWith(_UserLoggedIn value, $Res Function(_UserLoggedIn) _then) = __$UserLoggedInCopyWithImpl;
@useResult
$Res call({
 String token, UserType userType
});




}
/// @nodoc
class __$UserLoggedInCopyWithImpl<$Res>
    implements _$UserLoggedInCopyWith<$Res> {
  __$UserLoggedInCopyWithImpl(this._self, this._then);

  final _UserLoggedIn _self;
  final $Res Function(_UserLoggedIn) _then;

/// Create a copy of AuthenticationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? token = null,Object? userType = null,}) {
  return _then(_UserLoggedIn(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,
  ));
}


}

/// @nodoc


class _UserLoggedOut implements AuthenticationEvent {
  const _UserLoggedOut();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserLoggedOut);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthenticationEvent.userLoggedOut()';
}


}




/// @nodoc
mixin _$AuthenticationState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthenticationState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthenticationState()';
}


}

/// @nodoc
class $AuthenticationStateCopyWith<$Res>  {
$AuthenticationStateCopyWith(AuthenticationState _, $Res Function(AuthenticationState) __);
}


/// Adds pattern-matching-related methods to [AuthenticationState].
extension AuthenticationStatePatterns on AuthenticationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Unknown value)?  unknown,TResult Function( _Authenticated value)?  authenticated,TResult Function( _UnAuthenticated value)?  unAuthenticated,TResult Function( _IncompleteSignup value)?  incompleteSignup,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Unknown() when unknown != null:
return unknown(_that);case _Authenticated() when authenticated != null:
return authenticated(_that);case _UnAuthenticated() when unAuthenticated != null:
return unAuthenticated(_that);case _IncompleteSignup() when incompleteSignup != null:
return incompleteSignup(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Unknown value)  unknown,required TResult Function( _Authenticated value)  authenticated,required TResult Function( _UnAuthenticated value)  unAuthenticated,required TResult Function( _IncompleteSignup value)  incompleteSignup,}){
final _that = this;
switch (_that) {
case _Unknown():
return unknown(_that);case _Authenticated():
return authenticated(_that);case _UnAuthenticated():
return unAuthenticated(_that);case _IncompleteSignup():
return incompleteSignup(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Unknown value)?  unknown,TResult? Function( _Authenticated value)?  authenticated,TResult? Function( _UnAuthenticated value)?  unAuthenticated,TResult? Function( _IncompleteSignup value)?  incompleteSignup,}){
final _that = this;
switch (_that) {
case _Unknown() when unknown != null:
return unknown(_that);case _Authenticated() when authenticated != null:
return authenticated(_that);case _UnAuthenticated() when unAuthenticated != null:
return unAuthenticated(_that);case _IncompleteSignup() when incompleteSignup != null:
return incompleteSignup(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unknown,TResult Function( UserType userType)?  authenticated,TResult Function()?  unAuthenticated,TResult Function( SignupFlow flow,  SignupState? oldSignupState)?  incompleteSignup,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Unknown() when unknown != null:
return unknown();case _Authenticated() when authenticated != null:
return authenticated(_that.userType);case _UnAuthenticated() when unAuthenticated != null:
return unAuthenticated();case _IncompleteSignup() when incompleteSignup != null:
return incompleteSignup(_that.flow,_that.oldSignupState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unknown,required TResult Function( UserType userType)  authenticated,required TResult Function()  unAuthenticated,required TResult Function( SignupFlow flow,  SignupState? oldSignupState)  incompleteSignup,}) {final _that = this;
switch (_that) {
case _Unknown():
return unknown();case _Authenticated():
return authenticated(_that.userType);case _UnAuthenticated():
return unAuthenticated();case _IncompleteSignup():
return incompleteSignup(_that.flow,_that.oldSignupState);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unknown,TResult? Function( UserType userType)?  authenticated,TResult? Function()?  unAuthenticated,TResult? Function( SignupFlow flow,  SignupState? oldSignupState)?  incompleteSignup,}) {final _that = this;
switch (_that) {
case _Unknown() when unknown != null:
return unknown();case _Authenticated() when authenticated != null:
return authenticated(_that.userType);case _UnAuthenticated() when unAuthenticated != null:
return unAuthenticated();case _IncompleteSignup() when incompleteSignup != null:
return incompleteSignup(_that.flow,_that.oldSignupState);case _:
  return null;

}
}

}

/// @nodoc


class _Unknown implements AuthenticationState {
  const _Unknown();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Unknown);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthenticationState.unknown()';
}


}




/// @nodoc


class _Authenticated implements AuthenticationState {
  const _Authenticated({required this.userType});
  

 final  UserType userType;

/// Create a copy of AuthenticationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthenticatedCopyWith<_Authenticated> get copyWith => __$AuthenticatedCopyWithImpl<_Authenticated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Authenticated&&(identical(other.userType, userType) || other.userType == userType));
}


@override
int get hashCode => Object.hash(runtimeType,userType);

@override
String toString() {
  return 'AuthenticationState.authenticated(userType: $userType)';
}


}

/// @nodoc
abstract mixin class _$AuthenticatedCopyWith<$Res> implements $AuthenticationStateCopyWith<$Res> {
  factory _$AuthenticatedCopyWith(_Authenticated value, $Res Function(_Authenticated) _then) = __$AuthenticatedCopyWithImpl;
@useResult
$Res call({
 UserType userType
});




}
/// @nodoc
class __$AuthenticatedCopyWithImpl<$Res>
    implements _$AuthenticatedCopyWith<$Res> {
  __$AuthenticatedCopyWithImpl(this._self, this._then);

  final _Authenticated _self;
  final $Res Function(_Authenticated) _then;

/// Create a copy of AuthenticationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userType = null,}) {
  return _then(_Authenticated(
userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,
  ));
}


}

/// @nodoc


class _UnAuthenticated implements AuthenticationState {
  const _UnAuthenticated();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnAuthenticated);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthenticationState.unAuthenticated()';
}


}




/// @nodoc


class _IncompleteSignup implements AuthenticationState {
  const _IncompleteSignup({required this.flow, this.oldSignupState});
  

 final  SignupFlow flow;
 final  SignupState? oldSignupState;

/// Create a copy of AuthenticationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IncompleteSignupCopyWith<_IncompleteSignup> get copyWith => __$IncompleteSignupCopyWithImpl<_IncompleteSignup>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IncompleteSignup&&(identical(other.flow, flow) || other.flow == flow)&&(identical(other.oldSignupState, oldSignupState) || other.oldSignupState == oldSignupState));
}


@override
int get hashCode => Object.hash(runtimeType,flow,oldSignupState);

@override
String toString() {
  return 'AuthenticationState.incompleteSignup(flow: $flow, oldSignupState: $oldSignupState)';
}


}

/// @nodoc
abstract mixin class _$IncompleteSignupCopyWith<$Res> implements $AuthenticationStateCopyWith<$Res> {
  factory _$IncompleteSignupCopyWith(_IncompleteSignup value, $Res Function(_IncompleteSignup) _then) = __$IncompleteSignupCopyWithImpl;
@useResult
$Res call({
 SignupFlow flow, SignupState? oldSignupState
});


$SignupStateCopyWith<$Res>? get oldSignupState;

}
/// @nodoc
class __$IncompleteSignupCopyWithImpl<$Res>
    implements _$IncompleteSignupCopyWith<$Res> {
  __$IncompleteSignupCopyWithImpl(this._self, this._then);

  final _IncompleteSignup _self;
  final $Res Function(_IncompleteSignup) _then;

/// Create a copy of AuthenticationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? flow = null,Object? oldSignupState = freezed,}) {
  return _then(_IncompleteSignup(
flow: null == flow ? _self.flow : flow // ignore: cast_nullable_to_non_nullable
as SignupFlow,oldSignupState: freezed == oldSignupState ? _self.oldSignupState : oldSignupState // ignore: cast_nullable_to_non_nullable
as SignupState?,
  ));
}

/// Create a copy of AuthenticationState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SignupStateCopyWith<$Res>? get oldSignupState {
    if (_self.oldSignupState == null) {
    return null;
  }

  return $SignupStateCopyWith<$Res>(_self.oldSignupState!, (value) {
    return _then(_self.copyWith(oldSignupState: value));
  });
}
}

// dart format on
