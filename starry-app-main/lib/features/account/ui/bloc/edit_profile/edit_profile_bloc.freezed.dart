// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edit_profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EditProfileEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EditProfileEvent()';
}


}

/// @nodoc
class $EditProfileEventCopyWith<$Res>  {
$EditProfileEventCopyWith(EditProfileEvent _, $Res Function(EditProfileEvent) __);
}


/// Adds pattern-matching-related methods to [EditProfileEvent].
extension EditProfileEventPatterns on EditProfileEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FirstNameChanged value)?  firstNameChanged,TResult Function( _LastNameChanged value)?  lastNameChanged,TResult Function( _BirthdayChanged value)?  birthdayChanged,TResult Function( _GenderChanged value)?  genderChanged,TResult Function( _CountryChanged value)?  countryChanged,TResult Function( _SubmitProfile value)?  submitProfile,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FirstNameChanged() when firstNameChanged != null:
return firstNameChanged(_that);case _LastNameChanged() when lastNameChanged != null:
return lastNameChanged(_that);case _BirthdayChanged() when birthdayChanged != null:
return birthdayChanged(_that);case _GenderChanged() when genderChanged != null:
return genderChanged(_that);case _CountryChanged() when countryChanged != null:
return countryChanged(_that);case _SubmitProfile() when submitProfile != null:
return submitProfile(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FirstNameChanged value)  firstNameChanged,required TResult Function( _LastNameChanged value)  lastNameChanged,required TResult Function( _BirthdayChanged value)  birthdayChanged,required TResult Function( _GenderChanged value)  genderChanged,required TResult Function( _CountryChanged value)  countryChanged,required TResult Function( _SubmitProfile value)  submitProfile,}){
final _that = this;
switch (_that) {
case _FirstNameChanged():
return firstNameChanged(_that);case _LastNameChanged():
return lastNameChanged(_that);case _BirthdayChanged():
return birthdayChanged(_that);case _GenderChanged():
return genderChanged(_that);case _CountryChanged():
return countryChanged(_that);case _SubmitProfile():
return submitProfile(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FirstNameChanged value)?  firstNameChanged,TResult? Function( _LastNameChanged value)?  lastNameChanged,TResult? Function( _BirthdayChanged value)?  birthdayChanged,TResult? Function( _GenderChanged value)?  genderChanged,TResult? Function( _CountryChanged value)?  countryChanged,TResult? Function( _SubmitProfile value)?  submitProfile,}){
final _that = this;
switch (_that) {
case _FirstNameChanged() when firstNameChanged != null:
return firstNameChanged(_that);case _LastNameChanged() when lastNameChanged != null:
return lastNameChanged(_that);case _BirthdayChanged() when birthdayChanged != null:
return birthdayChanged(_that);case _GenderChanged() when genderChanged != null:
return genderChanged(_that);case _CountryChanged() when countryChanged != null:
return countryChanged(_that);case _SubmitProfile() when submitProfile != null:
return submitProfile(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String firstName)?  firstNameChanged,TResult Function( String lastName)?  lastNameChanged,TResult Function( DateTime birthDay)?  birthdayChanged,TResult Function( Gender gender)?  genderChanged,TResult Function( String country)?  countryChanged,TResult Function()?  submitProfile,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FirstNameChanged() when firstNameChanged != null:
return firstNameChanged(_that.firstName);case _LastNameChanged() when lastNameChanged != null:
return lastNameChanged(_that.lastName);case _BirthdayChanged() when birthdayChanged != null:
return birthdayChanged(_that.birthDay);case _GenderChanged() when genderChanged != null:
return genderChanged(_that.gender);case _CountryChanged() when countryChanged != null:
return countryChanged(_that.country);case _SubmitProfile() when submitProfile != null:
return submitProfile();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String firstName)  firstNameChanged,required TResult Function( String lastName)  lastNameChanged,required TResult Function( DateTime birthDay)  birthdayChanged,required TResult Function( Gender gender)  genderChanged,required TResult Function( String country)  countryChanged,required TResult Function()  submitProfile,}) {final _that = this;
switch (_that) {
case _FirstNameChanged():
return firstNameChanged(_that.firstName);case _LastNameChanged():
return lastNameChanged(_that.lastName);case _BirthdayChanged():
return birthdayChanged(_that.birthDay);case _GenderChanged():
return genderChanged(_that.gender);case _CountryChanged():
return countryChanged(_that.country);case _SubmitProfile():
return submitProfile();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String firstName)?  firstNameChanged,TResult? Function( String lastName)?  lastNameChanged,TResult? Function( DateTime birthDay)?  birthdayChanged,TResult? Function( Gender gender)?  genderChanged,TResult? Function( String country)?  countryChanged,TResult? Function()?  submitProfile,}) {final _that = this;
switch (_that) {
case _FirstNameChanged() when firstNameChanged != null:
return firstNameChanged(_that.firstName);case _LastNameChanged() when lastNameChanged != null:
return lastNameChanged(_that.lastName);case _BirthdayChanged() when birthdayChanged != null:
return birthdayChanged(_that.birthDay);case _GenderChanged() when genderChanged != null:
return genderChanged(_that.gender);case _CountryChanged() when countryChanged != null:
return countryChanged(_that.country);case _SubmitProfile() when submitProfile != null:
return submitProfile();case _:
  return null;

}
}

}

/// @nodoc


class _FirstNameChanged implements EditProfileEvent {
  const _FirstNameChanged({required this.firstName});
  

 final  String firstName;

/// Create a copy of EditProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FirstNameChangedCopyWith<_FirstNameChanged> get copyWith => __$FirstNameChangedCopyWithImpl<_FirstNameChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FirstNameChanged&&(identical(other.firstName, firstName) || other.firstName == firstName));
}


@override
int get hashCode => Object.hash(runtimeType,firstName);

@override
String toString() {
  return 'EditProfileEvent.firstNameChanged(firstName: $firstName)';
}


}

/// @nodoc
abstract mixin class _$FirstNameChangedCopyWith<$Res> implements $EditProfileEventCopyWith<$Res> {
  factory _$FirstNameChangedCopyWith(_FirstNameChanged value, $Res Function(_FirstNameChanged) _then) = __$FirstNameChangedCopyWithImpl;
@useResult
$Res call({
 String firstName
});




}
/// @nodoc
class __$FirstNameChangedCopyWithImpl<$Res>
    implements _$FirstNameChangedCopyWith<$Res> {
  __$FirstNameChangedCopyWithImpl(this._self, this._then);

  final _FirstNameChanged _self;
  final $Res Function(_FirstNameChanged) _then;

/// Create a copy of EditProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? firstName = null,}) {
  return _then(_FirstNameChanged(
firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _LastNameChanged implements EditProfileEvent {
  const _LastNameChanged({required this.lastName});
  

 final  String lastName;

/// Create a copy of EditProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LastNameChangedCopyWith<_LastNameChanged> get copyWith => __$LastNameChangedCopyWithImpl<_LastNameChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LastNameChanged&&(identical(other.lastName, lastName) || other.lastName == lastName));
}


@override
int get hashCode => Object.hash(runtimeType,lastName);

@override
String toString() {
  return 'EditProfileEvent.lastNameChanged(lastName: $lastName)';
}


}

/// @nodoc
abstract mixin class _$LastNameChangedCopyWith<$Res> implements $EditProfileEventCopyWith<$Res> {
  factory _$LastNameChangedCopyWith(_LastNameChanged value, $Res Function(_LastNameChanged) _then) = __$LastNameChangedCopyWithImpl;
@useResult
$Res call({
 String lastName
});




}
/// @nodoc
class __$LastNameChangedCopyWithImpl<$Res>
    implements _$LastNameChangedCopyWith<$Res> {
  __$LastNameChangedCopyWithImpl(this._self, this._then);

  final _LastNameChanged _self;
  final $Res Function(_LastNameChanged) _then;

/// Create a copy of EditProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lastName = null,}) {
  return _then(_LastNameChanged(
lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _BirthdayChanged implements EditProfileEvent {
  const _BirthdayChanged({required this.birthDay});
  

 final  DateTime birthDay;

/// Create a copy of EditProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BirthdayChangedCopyWith<_BirthdayChanged> get copyWith => __$BirthdayChangedCopyWithImpl<_BirthdayChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BirthdayChanged&&(identical(other.birthDay, birthDay) || other.birthDay == birthDay));
}


@override
int get hashCode => Object.hash(runtimeType,birthDay);

@override
String toString() {
  return 'EditProfileEvent.birthdayChanged(birthDay: $birthDay)';
}


}

/// @nodoc
abstract mixin class _$BirthdayChangedCopyWith<$Res> implements $EditProfileEventCopyWith<$Res> {
  factory _$BirthdayChangedCopyWith(_BirthdayChanged value, $Res Function(_BirthdayChanged) _then) = __$BirthdayChangedCopyWithImpl;
@useResult
$Res call({
 DateTime birthDay
});




}
/// @nodoc
class __$BirthdayChangedCopyWithImpl<$Res>
    implements _$BirthdayChangedCopyWith<$Res> {
  __$BirthdayChangedCopyWithImpl(this._self, this._then);

  final _BirthdayChanged _self;
  final $Res Function(_BirthdayChanged) _then;

/// Create a copy of EditProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? birthDay = null,}) {
  return _then(_BirthdayChanged(
birthDay: null == birthDay ? _self.birthDay : birthDay // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class _GenderChanged implements EditProfileEvent {
  const _GenderChanged({required this.gender});
  

 final  Gender gender;

/// Create a copy of EditProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GenderChangedCopyWith<_GenderChanged> get copyWith => __$GenderChangedCopyWithImpl<_GenderChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GenderChanged&&(identical(other.gender, gender) || other.gender == gender));
}


@override
int get hashCode => Object.hash(runtimeType,gender);

@override
String toString() {
  return 'EditProfileEvent.genderChanged(gender: $gender)';
}


}

/// @nodoc
abstract mixin class _$GenderChangedCopyWith<$Res> implements $EditProfileEventCopyWith<$Res> {
  factory _$GenderChangedCopyWith(_GenderChanged value, $Res Function(_GenderChanged) _then) = __$GenderChangedCopyWithImpl;
@useResult
$Res call({
 Gender gender
});




}
/// @nodoc
class __$GenderChangedCopyWithImpl<$Res>
    implements _$GenderChangedCopyWith<$Res> {
  __$GenderChangedCopyWithImpl(this._self, this._then);

  final _GenderChanged _self;
  final $Res Function(_GenderChanged) _then;

/// Create a copy of EditProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? gender = null,}) {
  return _then(_GenderChanged(
gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as Gender,
  ));
}


}

/// @nodoc


class _CountryChanged implements EditProfileEvent {
  const _CountryChanged({required this.country});
  

 final  String country;

/// Create a copy of EditProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CountryChangedCopyWith<_CountryChanged> get copyWith => __$CountryChangedCopyWithImpl<_CountryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CountryChanged&&(identical(other.country, country) || other.country == country));
}


@override
int get hashCode => Object.hash(runtimeType,country);

@override
String toString() {
  return 'EditProfileEvent.countryChanged(country: $country)';
}


}

/// @nodoc
abstract mixin class _$CountryChangedCopyWith<$Res> implements $EditProfileEventCopyWith<$Res> {
  factory _$CountryChangedCopyWith(_CountryChanged value, $Res Function(_CountryChanged) _then) = __$CountryChangedCopyWithImpl;
@useResult
$Res call({
 String country
});




}
/// @nodoc
class __$CountryChangedCopyWithImpl<$Res>
    implements _$CountryChangedCopyWith<$Res> {
  __$CountryChangedCopyWithImpl(this._self, this._then);

  final _CountryChanged _self;
  final $Res Function(_CountryChanged) _then;

/// Create a copy of EditProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? country = null,}) {
  return _then(_CountryChanged(
country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SubmitProfile implements EditProfileEvent {
  const _SubmitProfile();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitProfile);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'EditProfileEvent.submitProfile()';
}


}




/// @nodoc
mixin _$EditProfileState {

 User get originalUser; User get editedUser; OperationStatus get status; String? get errorMessage;
/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditProfileStateCopyWith<EditProfileState> get copyWith => _$EditProfileStateCopyWithImpl<EditProfileState>(this as EditProfileState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditProfileState&&(identical(other.originalUser, originalUser) || other.originalUser == originalUser)&&(identical(other.editedUser, editedUser) || other.editedUser == editedUser)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,originalUser,editedUser,status,errorMessage);

@override
String toString() {
  return 'EditProfileState(originalUser: $originalUser, editedUser: $editedUser, status: $status, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $EditProfileStateCopyWith<$Res>  {
  factory $EditProfileStateCopyWith(EditProfileState value, $Res Function(EditProfileState) _then) = _$EditProfileStateCopyWithImpl;
@useResult
$Res call({
 User originalUser, User editedUser, OperationStatus status, String? errorMessage
});


$UserCopyWith<$Res> get originalUser;$UserCopyWith<$Res> get editedUser;

}
/// @nodoc
class _$EditProfileStateCopyWithImpl<$Res>
    implements $EditProfileStateCopyWith<$Res> {
  _$EditProfileStateCopyWithImpl(this._self, this._then);

  final EditProfileState _self;
  final $Res Function(EditProfileState) _then;

/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? originalUser = null,Object? editedUser = null,Object? status = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
originalUser: null == originalUser ? _self.originalUser : originalUser // ignore: cast_nullable_to_non_nullable
as User,editedUser: null == editedUser ? _self.editedUser : editedUser // ignore: cast_nullable_to_non_nullable
as User,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OperationStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get originalUser {
  
  return $UserCopyWith<$Res>(_self.originalUser, (value) {
    return _then(_self.copyWith(originalUser: value));
  });
}/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get editedUser {
  
  return $UserCopyWith<$Res>(_self.editedUser, (value) {
    return _then(_self.copyWith(editedUser: value));
  });
}
}


/// Adds pattern-matching-related methods to [EditProfileState].
extension EditProfileStatePatterns on EditProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditProfileState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditProfileState value)  $default,){
final _that = this;
switch (_that) {
case _EditProfileState():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _EditProfileState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( User originalUser,  User editedUser,  OperationStatus status,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditProfileState() when $default != null:
return $default(_that.originalUser,_that.editedUser,_that.status,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( User originalUser,  User editedUser,  OperationStatus status,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _EditProfileState():
return $default(_that.originalUser,_that.editedUser,_that.status,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( User originalUser,  User editedUser,  OperationStatus status,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _EditProfileState() when $default != null:
return $default(_that.originalUser,_that.editedUser,_that.status,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _EditProfileState extends EditProfileState {
  const _EditProfileState({required this.originalUser, required this.editedUser, this.status = OperationStatus.initial, this.errorMessage}): super._();
  

@override final  User originalUser;
@override final  User editedUser;
@override@JsonKey() final  OperationStatus status;
@override final  String? errorMessage;

/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditProfileStateCopyWith<_EditProfileState> get copyWith => __$EditProfileStateCopyWithImpl<_EditProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditProfileState&&(identical(other.originalUser, originalUser) || other.originalUser == originalUser)&&(identical(other.editedUser, editedUser) || other.editedUser == editedUser)&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,originalUser,editedUser,status,errorMessage);

@override
String toString() {
  return 'EditProfileState(originalUser: $originalUser, editedUser: $editedUser, status: $status, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$EditProfileStateCopyWith<$Res> implements $EditProfileStateCopyWith<$Res> {
  factory _$EditProfileStateCopyWith(_EditProfileState value, $Res Function(_EditProfileState) _then) = __$EditProfileStateCopyWithImpl;
@override @useResult
$Res call({
 User originalUser, User editedUser, OperationStatus status, String? errorMessage
});


@override $UserCopyWith<$Res> get originalUser;@override $UserCopyWith<$Res> get editedUser;

}
/// @nodoc
class __$EditProfileStateCopyWithImpl<$Res>
    implements _$EditProfileStateCopyWith<$Res> {
  __$EditProfileStateCopyWithImpl(this._self, this._then);

  final _EditProfileState _self;
  final $Res Function(_EditProfileState) _then;

/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? originalUser = null,Object? editedUser = null,Object? status = null,Object? errorMessage = freezed,}) {
  return _then(_EditProfileState(
originalUser: null == originalUser ? _self.originalUser : originalUser // ignore: cast_nullable_to_non_nullable
as User,editedUser: null == editedUser ? _self.editedUser : editedUser // ignore: cast_nullable_to_non_nullable
as User,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OperationStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get originalUser {
  
  return $UserCopyWith<$Res>(_self.originalUser, (value) {
    return _then(_self.copyWith(originalUser: value));
  });
}/// Create a copy of EditProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get editedUser {
  
  return $UserCopyWith<$Res>(_self.editedUser, (value) {
    return _then(_self.copyWith(editedUser: value));
  });
}
}

// dart format on
