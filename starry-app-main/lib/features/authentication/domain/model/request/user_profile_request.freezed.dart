// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserProfileRequest implements DiagnosticableTreeMixin {

 String get firstName; String get lastName; DateTime get birthDate; String get gender; String get country; String get email; bool get termsAccepted;
/// Create a copy of UserProfileRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserProfileRequestCopyWith<UserProfileRequest> get copyWith => _$UserProfileRequestCopyWithImpl<UserProfileRequest>(this as UserProfileRequest, _$identity);

  /// Serializes this UserProfileRequest to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'UserProfileRequest'))
    ..add(DiagnosticsProperty('firstName', firstName))..add(DiagnosticsProperty('lastName', lastName))..add(DiagnosticsProperty('birthDate', birthDate))..add(DiagnosticsProperty('gender', gender))..add(DiagnosticsProperty('country', country))..add(DiagnosticsProperty('email', email))..add(DiagnosticsProperty('termsAccepted', termsAccepted));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserProfileRequest&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.country, country) || other.country == country)&&(identical(other.email, email) || other.email == email)&&(identical(other.termsAccepted, termsAccepted) || other.termsAccepted == termsAccepted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,firstName,lastName,birthDate,gender,country,email,termsAccepted);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'UserProfileRequest(firstName: $firstName, lastName: $lastName, birthDate: $birthDate, gender: $gender, country: $country, email: $email, termsAccepted: $termsAccepted)';
}


}

/// @nodoc
abstract mixin class $UserProfileRequestCopyWith<$Res>  {
  factory $UserProfileRequestCopyWith(UserProfileRequest value, $Res Function(UserProfileRequest) _then) = _$UserProfileRequestCopyWithImpl;
@useResult
$Res call({
 String firstName, String lastName, DateTime birthDate, String gender, String country, String email, bool termsAccepted
});




}
/// @nodoc
class _$UserProfileRequestCopyWithImpl<$Res>
    implements $UserProfileRequestCopyWith<$Res> {
  _$UserProfileRequestCopyWithImpl(this._self, this._then);

  final UserProfileRequest _self;
  final $Res Function(UserProfileRequest) _then;

/// Create a copy of UserProfileRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? firstName = null,Object? lastName = null,Object? birthDate = null,Object? gender = null,Object? country = null,Object? email = null,Object? termsAccepted = null,}) {
  return _then(_self.copyWith(
firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,termsAccepted: null == termsAccepted ? _self.termsAccepted : termsAccepted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [UserProfileRequest].
extension UserProfileRequestPatterns on UserProfileRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserProfileRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserProfileRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserProfileRequest value)  $default,){
final _that = this;
switch (_that) {
case _UserProfileRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserProfileRequest value)?  $default,){
final _that = this;
switch (_that) {
case _UserProfileRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String firstName,  String lastName,  DateTime birthDate,  String gender,  String country,  String email,  bool termsAccepted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserProfileRequest() when $default != null:
return $default(_that.firstName,_that.lastName,_that.birthDate,_that.gender,_that.country,_that.email,_that.termsAccepted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String firstName,  String lastName,  DateTime birthDate,  String gender,  String country,  String email,  bool termsAccepted)  $default,) {final _that = this;
switch (_that) {
case _UserProfileRequest():
return $default(_that.firstName,_that.lastName,_that.birthDate,_that.gender,_that.country,_that.email,_that.termsAccepted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String firstName,  String lastName,  DateTime birthDate,  String gender,  String country,  String email,  bool termsAccepted)?  $default,) {final _that = this;
switch (_that) {
case _UserProfileRequest() when $default != null:
return $default(_that.firstName,_that.lastName,_that.birthDate,_that.gender,_that.country,_that.email,_that.termsAccepted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserProfileRequest with DiagnosticableTreeMixin implements UserProfileRequest {
  const _UserProfileRequest({required this.firstName, required this.lastName, required this.birthDate, required this.gender, required this.country, required this.email, required this.termsAccepted});
  factory _UserProfileRequest.fromJson(Map<String, dynamic> json) => _$UserProfileRequestFromJson(json);

@override final  String firstName;
@override final  String lastName;
@override final  DateTime birthDate;
@override final  String gender;
@override final  String country;
@override final  String email;
@override final  bool termsAccepted;

/// Create a copy of UserProfileRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserProfileRequestCopyWith<_UserProfileRequest> get copyWith => __$UserProfileRequestCopyWithImpl<_UserProfileRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserProfileRequestToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'UserProfileRequest'))
    ..add(DiagnosticsProperty('firstName', firstName))..add(DiagnosticsProperty('lastName', lastName))..add(DiagnosticsProperty('birthDate', birthDate))..add(DiagnosticsProperty('gender', gender))..add(DiagnosticsProperty('country', country))..add(DiagnosticsProperty('email', email))..add(DiagnosticsProperty('termsAccepted', termsAccepted));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserProfileRequest&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.country, country) || other.country == country)&&(identical(other.email, email) || other.email == email)&&(identical(other.termsAccepted, termsAccepted) || other.termsAccepted == termsAccepted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,firstName,lastName,birthDate,gender,country,email,termsAccepted);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'UserProfileRequest(firstName: $firstName, lastName: $lastName, birthDate: $birthDate, gender: $gender, country: $country, email: $email, termsAccepted: $termsAccepted)';
}


}

/// @nodoc
abstract mixin class _$UserProfileRequestCopyWith<$Res> implements $UserProfileRequestCopyWith<$Res> {
  factory _$UserProfileRequestCopyWith(_UserProfileRequest value, $Res Function(_UserProfileRequest) _then) = __$UserProfileRequestCopyWithImpl;
@override @useResult
$Res call({
 String firstName, String lastName, DateTime birthDate, String gender, String country, String email, bool termsAccepted
});




}
/// @nodoc
class __$UserProfileRequestCopyWithImpl<$Res>
    implements _$UserProfileRequestCopyWith<$Res> {
  __$UserProfileRequestCopyWithImpl(this._self, this._then);

  final _UserProfileRequest _self;
  final $Res Function(_UserProfileRequest) _then;

/// Create a copy of UserProfileRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? firstName = null,Object? lastName = null,Object? birthDate = null,Object? gender = null,Object? country = null,Object? email = null,Object? termsAccepted = null,}) {
  return _then(_UserProfileRequest(
firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,termsAccepted: null == termsAccepted ? _self.termsAccepted : termsAccepted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
