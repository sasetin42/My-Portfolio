// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
User _$UserFromJson(
  Map<String, dynamic> json
) {
        switch (json['runtimeType']) {
                  case 'teacher':
          return _Teacher.fromJson(
            json
          );
                case 'student':
          return _Student.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'runtimeType',
  'User',
  'Invalid union type "${json['runtimeType']}"!'
);
        }
      
}

/// @nodoc
mixin _$User {

 String get email; String get userId; UserType get userType; String get firstName; String get lastName; DateTime get birthDate; Gender get gender; String get country; bool get termsAccepted; DateTime? get termsAcceptedAt; String? get avatarKey; DateTime? get avatarUpdatedAt; DateTime get createdAt; DateTime get updatedAt; String? get avatarBase64;
/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserCopyWith<User> get copyWith => _$UserCopyWithImpl<User>(this as User, _$identity);

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is User&&(identical(other.email, email) || other.email == email)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.userType, userType) || other.userType == userType)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.country, country) || other.country == country)&&(identical(other.termsAccepted, termsAccepted) || other.termsAccepted == termsAccepted)&&(identical(other.termsAcceptedAt, termsAcceptedAt) || other.termsAcceptedAt == termsAcceptedAt)&&(identical(other.avatarKey, avatarKey) || other.avatarKey == avatarKey)&&(identical(other.avatarUpdatedAt, avatarUpdatedAt) || other.avatarUpdatedAt == avatarUpdatedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.avatarBase64, avatarBase64) || other.avatarBase64 == avatarBase64));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,userId,userType,firstName,lastName,birthDate,gender,country,termsAccepted,termsAcceptedAt,avatarKey,avatarUpdatedAt,createdAt,updatedAt,avatarBase64);

@override
String toString() {
  return 'User(email: $email, userId: $userId, userType: $userType, firstName: $firstName, lastName: $lastName, birthDate: $birthDate, gender: $gender, country: $country, termsAccepted: $termsAccepted, termsAcceptedAt: $termsAcceptedAt, avatarKey: $avatarKey, avatarUpdatedAt: $avatarUpdatedAt, createdAt: $createdAt, updatedAt: $updatedAt, avatarBase64: $avatarBase64)';
}


}

/// @nodoc
abstract mixin class $UserCopyWith<$Res>  {
  factory $UserCopyWith(User value, $Res Function(User) _then) = _$UserCopyWithImpl;
@useResult
$Res call({
 String email, String userId, UserType userType, String firstName, String lastName, DateTime birthDate, Gender gender, String country, bool termsAccepted, DateTime? termsAcceptedAt, String? avatarKey, DateTime? avatarUpdatedAt, DateTime createdAt, DateTime updatedAt, String? avatarBase64
});




}
/// @nodoc
class _$UserCopyWithImpl<$Res>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._self, this._then);

  final User _self;
  final $Res Function(User) _then;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? userId = null,Object? userType = null,Object? firstName = null,Object? lastName = null,Object? birthDate = null,Object? gender = null,Object? country = null,Object? termsAccepted = null,Object? termsAcceptedAt = freezed,Object? avatarKey = freezed,Object? avatarUpdatedAt = freezed,Object? createdAt = null,Object? updatedAt = null,Object? avatarBase64 = freezed,}) {
  return _then(_self.copyWith(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as Gender,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,termsAccepted: null == termsAccepted ? _self.termsAccepted : termsAccepted // ignore: cast_nullable_to_non_nullable
as bool,termsAcceptedAt: freezed == termsAcceptedAt ? _self.termsAcceptedAt : termsAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,avatarKey: freezed == avatarKey ? _self.avatarKey : avatarKey // ignore: cast_nullable_to_non_nullable
as String?,avatarUpdatedAt: freezed == avatarUpdatedAt ? _self.avatarUpdatedAt : avatarUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,avatarBase64: freezed == avatarBase64 ? _self.avatarBase64 : avatarBase64 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [User].
extension UserPatterns on User {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Teacher value)?  teacher,TResult Function( _Student value)?  student,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Teacher() when teacher != null:
return teacher(_that);case _Student() when student != null:
return student(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Teacher value)  teacher,required TResult Function( _Student value)  student,}){
final _that = this;
switch (_that) {
case _Teacher():
return teacher(_that);case _Student():
return student(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Teacher value)?  teacher,TResult? Function( _Student value)?  student,}){
final _that = this;
switch (_that) {
case _Teacher() when teacher != null:
return teacher(_that);case _Student() when student != null:
return student(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String email,  String userId,  UserType userType,  String firstName,  String lastName,  DateTime birthDate,  Gender gender,  String country,  bool termsAccepted,  DateTime? termsAcceptedAt,  String? avatarKey,  DateTime? avatarUpdatedAt,  DateTime createdAt,  DateTime updatedAt,  String? avatarBase64)?  teacher,TResult Function( String email,  String userId,  UserType userType,  String firstName,  String lastName,  DateTime birthDate,  Gender gender,  String country,  bool termsAccepted,  DateTime? termsAcceptedAt,  String? avatarKey,  DateTime? avatarUpdatedAt,  DateTime createdAt,  DateTime updatedAt,  String? avatarBase64)?  student,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Teacher() when teacher != null:
return teacher(_that.email,_that.userId,_that.userType,_that.firstName,_that.lastName,_that.birthDate,_that.gender,_that.country,_that.termsAccepted,_that.termsAcceptedAt,_that.avatarKey,_that.avatarUpdatedAt,_that.createdAt,_that.updatedAt,_that.avatarBase64);case _Student() when student != null:
return student(_that.email,_that.userId,_that.userType,_that.firstName,_that.lastName,_that.birthDate,_that.gender,_that.country,_that.termsAccepted,_that.termsAcceptedAt,_that.avatarKey,_that.avatarUpdatedAt,_that.createdAt,_that.updatedAt,_that.avatarBase64);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String email,  String userId,  UserType userType,  String firstName,  String lastName,  DateTime birthDate,  Gender gender,  String country,  bool termsAccepted,  DateTime? termsAcceptedAt,  String? avatarKey,  DateTime? avatarUpdatedAt,  DateTime createdAt,  DateTime updatedAt,  String? avatarBase64)  teacher,required TResult Function( String email,  String userId,  UserType userType,  String firstName,  String lastName,  DateTime birthDate,  Gender gender,  String country,  bool termsAccepted,  DateTime? termsAcceptedAt,  String? avatarKey,  DateTime? avatarUpdatedAt,  DateTime createdAt,  DateTime updatedAt,  String? avatarBase64)  student,}) {final _that = this;
switch (_that) {
case _Teacher():
return teacher(_that.email,_that.userId,_that.userType,_that.firstName,_that.lastName,_that.birthDate,_that.gender,_that.country,_that.termsAccepted,_that.termsAcceptedAt,_that.avatarKey,_that.avatarUpdatedAt,_that.createdAt,_that.updatedAt,_that.avatarBase64);case _Student():
return student(_that.email,_that.userId,_that.userType,_that.firstName,_that.lastName,_that.birthDate,_that.gender,_that.country,_that.termsAccepted,_that.termsAcceptedAt,_that.avatarKey,_that.avatarUpdatedAt,_that.createdAt,_that.updatedAt,_that.avatarBase64);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String email,  String userId,  UserType userType,  String firstName,  String lastName,  DateTime birthDate,  Gender gender,  String country,  bool termsAccepted,  DateTime? termsAcceptedAt,  String? avatarKey,  DateTime? avatarUpdatedAt,  DateTime createdAt,  DateTime updatedAt,  String? avatarBase64)?  teacher,TResult? Function( String email,  String userId,  UserType userType,  String firstName,  String lastName,  DateTime birthDate,  Gender gender,  String country,  bool termsAccepted,  DateTime? termsAcceptedAt,  String? avatarKey,  DateTime? avatarUpdatedAt,  DateTime createdAt,  DateTime updatedAt,  String? avatarBase64)?  student,}) {final _that = this;
switch (_that) {
case _Teacher() when teacher != null:
return teacher(_that.email,_that.userId,_that.userType,_that.firstName,_that.lastName,_that.birthDate,_that.gender,_that.country,_that.termsAccepted,_that.termsAcceptedAt,_that.avatarKey,_that.avatarUpdatedAt,_that.createdAt,_that.updatedAt,_that.avatarBase64);case _Student() when student != null:
return student(_that.email,_that.userId,_that.userType,_that.firstName,_that.lastName,_that.birthDate,_that.gender,_that.country,_that.termsAccepted,_that.termsAcceptedAt,_that.avatarKey,_that.avatarUpdatedAt,_that.createdAt,_that.updatedAt,_that.avatarBase64);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Teacher implements User {
  const _Teacher({required this.email, required this.userId, required this.userType, required this.firstName, required this.lastName, required this.birthDate, required this.gender, required this.country, required this.termsAccepted, this.termsAcceptedAt, this.avatarKey, this.avatarUpdatedAt, required this.createdAt, required this.updatedAt, this.avatarBase64, final  String? $type}): $type = $type ?? 'teacher';
  factory _Teacher.fromJson(Map<String, dynamic> json) => _$TeacherFromJson(json);

@override final  String email;
@override final  String userId;
@override final  UserType userType;
@override final  String firstName;
@override final  String lastName;
@override final  DateTime birthDate;
@override final  Gender gender;
@override final  String country;
@override final  bool termsAccepted;
@override final  DateTime? termsAcceptedAt;
@override final  String? avatarKey;
@override final  DateTime? avatarUpdatedAt;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  String? avatarBase64;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeacherCopyWith<_Teacher> get copyWith => __$TeacherCopyWithImpl<_Teacher>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeacherToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Teacher&&(identical(other.email, email) || other.email == email)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.userType, userType) || other.userType == userType)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.country, country) || other.country == country)&&(identical(other.termsAccepted, termsAccepted) || other.termsAccepted == termsAccepted)&&(identical(other.termsAcceptedAt, termsAcceptedAt) || other.termsAcceptedAt == termsAcceptedAt)&&(identical(other.avatarKey, avatarKey) || other.avatarKey == avatarKey)&&(identical(other.avatarUpdatedAt, avatarUpdatedAt) || other.avatarUpdatedAt == avatarUpdatedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.avatarBase64, avatarBase64) || other.avatarBase64 == avatarBase64));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,userId,userType,firstName,lastName,birthDate,gender,country,termsAccepted,termsAcceptedAt,avatarKey,avatarUpdatedAt,createdAt,updatedAt,avatarBase64);

@override
String toString() {
  return 'User.teacher(email: $email, userId: $userId, userType: $userType, firstName: $firstName, lastName: $lastName, birthDate: $birthDate, gender: $gender, country: $country, termsAccepted: $termsAccepted, termsAcceptedAt: $termsAcceptedAt, avatarKey: $avatarKey, avatarUpdatedAt: $avatarUpdatedAt, createdAt: $createdAt, updatedAt: $updatedAt, avatarBase64: $avatarBase64)';
}


}

/// @nodoc
abstract mixin class _$TeacherCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$TeacherCopyWith(_Teacher value, $Res Function(_Teacher) _then) = __$TeacherCopyWithImpl;
@override @useResult
$Res call({
 String email, String userId, UserType userType, String firstName, String lastName, DateTime birthDate, Gender gender, String country, bool termsAccepted, DateTime? termsAcceptedAt, String? avatarKey, DateTime? avatarUpdatedAt, DateTime createdAt, DateTime updatedAt, String? avatarBase64
});




}
/// @nodoc
class __$TeacherCopyWithImpl<$Res>
    implements _$TeacherCopyWith<$Res> {
  __$TeacherCopyWithImpl(this._self, this._then);

  final _Teacher _self;
  final $Res Function(_Teacher) _then;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? userId = null,Object? userType = null,Object? firstName = null,Object? lastName = null,Object? birthDate = null,Object? gender = null,Object? country = null,Object? termsAccepted = null,Object? termsAcceptedAt = freezed,Object? avatarKey = freezed,Object? avatarUpdatedAt = freezed,Object? createdAt = null,Object? updatedAt = null,Object? avatarBase64 = freezed,}) {
  return _then(_Teacher(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as Gender,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,termsAccepted: null == termsAccepted ? _self.termsAccepted : termsAccepted // ignore: cast_nullable_to_non_nullable
as bool,termsAcceptedAt: freezed == termsAcceptedAt ? _self.termsAcceptedAt : termsAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,avatarKey: freezed == avatarKey ? _self.avatarKey : avatarKey // ignore: cast_nullable_to_non_nullable
as String?,avatarUpdatedAt: freezed == avatarUpdatedAt ? _self.avatarUpdatedAt : avatarUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,avatarBase64: freezed == avatarBase64 ? _self.avatarBase64 : avatarBase64 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class _Student implements User {
  const _Student({required this.email, required this.userId, required this.userType, required this.firstName, required this.lastName, required this.birthDate, required this.gender, required this.country, required this.termsAccepted, this.termsAcceptedAt, this.avatarKey, this.avatarUpdatedAt, required this.createdAt, required this.updatedAt, this.avatarBase64, final  String? $type}): $type = $type ?? 'student';
  factory _Student.fromJson(Map<String, dynamic> json) => _$StudentFromJson(json);

@override final  String email;
@override final  String userId;
@override final  UserType userType;
@override final  String firstName;
@override final  String lastName;
@override final  DateTime birthDate;
@override final  Gender gender;
@override final  String country;
@override final  bool termsAccepted;
@override final  DateTime? termsAcceptedAt;
@override final  String? avatarKey;
@override final  DateTime? avatarUpdatedAt;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  String? avatarBase64;

@JsonKey(name: 'runtimeType')
final String $type;


/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StudentCopyWith<_Student> get copyWith => __$StudentCopyWithImpl<_Student>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StudentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Student&&(identical(other.email, email) || other.email == email)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.userType, userType) || other.userType == userType)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.country, country) || other.country == country)&&(identical(other.termsAccepted, termsAccepted) || other.termsAccepted == termsAccepted)&&(identical(other.termsAcceptedAt, termsAcceptedAt) || other.termsAcceptedAt == termsAcceptedAt)&&(identical(other.avatarKey, avatarKey) || other.avatarKey == avatarKey)&&(identical(other.avatarUpdatedAt, avatarUpdatedAt) || other.avatarUpdatedAt == avatarUpdatedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.avatarBase64, avatarBase64) || other.avatarBase64 == avatarBase64));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,email,userId,userType,firstName,lastName,birthDate,gender,country,termsAccepted,termsAcceptedAt,avatarKey,avatarUpdatedAt,createdAt,updatedAt,avatarBase64);

@override
String toString() {
  return 'User.student(email: $email, userId: $userId, userType: $userType, firstName: $firstName, lastName: $lastName, birthDate: $birthDate, gender: $gender, country: $country, termsAccepted: $termsAccepted, termsAcceptedAt: $termsAcceptedAt, avatarKey: $avatarKey, avatarUpdatedAt: $avatarUpdatedAt, createdAt: $createdAt, updatedAt: $updatedAt, avatarBase64: $avatarBase64)';
}


}

/// @nodoc
abstract mixin class _$StudentCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$StudentCopyWith(_Student value, $Res Function(_Student) _then) = __$StudentCopyWithImpl;
@override @useResult
$Res call({
 String email, String userId, UserType userType, String firstName, String lastName, DateTime birthDate, Gender gender, String country, bool termsAccepted, DateTime? termsAcceptedAt, String? avatarKey, DateTime? avatarUpdatedAt, DateTime createdAt, DateTime updatedAt, String? avatarBase64
});




}
/// @nodoc
class __$StudentCopyWithImpl<$Res>
    implements _$StudentCopyWith<$Res> {
  __$StudentCopyWithImpl(this._self, this._then);

  final _Student _self;
  final $Res Function(_Student) _then;

/// Create a copy of User
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? userId = null,Object? userType = null,Object? firstName = null,Object? lastName = null,Object? birthDate = null,Object? gender = null,Object? country = null,Object? termsAccepted = null,Object? termsAcceptedAt = freezed,Object? avatarKey = freezed,Object? avatarUpdatedAt = freezed,Object? createdAt = null,Object? updatedAt = null,Object? avatarBase64 = freezed,}) {
  return _then(_Student(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userType: null == userType ? _self.userType : userType // ignore: cast_nullable_to_non_nullable
as UserType,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as Gender,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,termsAccepted: null == termsAccepted ? _self.termsAccepted : termsAccepted // ignore: cast_nullable_to_non_nullable
as bool,termsAcceptedAt: freezed == termsAcceptedAt ? _self.termsAcceptedAt : termsAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,avatarKey: freezed == avatarKey ? _self.avatarKey : avatarKey // ignore: cast_nullable_to_non_nullable
as String?,avatarUpdatedAt: freezed == avatarUpdatedAt ? _self.avatarUpdatedAt : avatarUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,avatarBase64: freezed == avatarBase64 ? _self.avatarBase64 : avatarBase64 // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
