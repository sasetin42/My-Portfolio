// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile_api_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserProfileApiModel {

 String get userId; String get firstName; String get lastName; String get birthDate; String get gender; String get country; bool get termsAccepted; DateTime get termsAcceptedAt; String? get avatarKey; DateTime? get avatarUpdatedAt; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of UserProfileApiModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserProfileApiModelCopyWith<UserProfileApiModel> get copyWith => _$UserProfileApiModelCopyWithImpl<UserProfileApiModel>(this as UserProfileApiModel, _$identity);

  /// Serializes this UserProfileApiModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserProfileApiModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.country, country) || other.country == country)&&(identical(other.termsAccepted, termsAccepted) || other.termsAccepted == termsAccepted)&&(identical(other.termsAcceptedAt, termsAcceptedAt) || other.termsAcceptedAt == termsAcceptedAt)&&(identical(other.avatarKey, avatarKey) || other.avatarKey == avatarKey)&&(identical(other.avatarUpdatedAt, avatarUpdatedAt) || other.avatarUpdatedAt == avatarUpdatedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,firstName,lastName,birthDate,gender,country,termsAccepted,termsAcceptedAt,avatarKey,avatarUpdatedAt,createdAt,updatedAt);

@override
String toString() {
  return 'UserProfileApiModel(userId: $userId, firstName: $firstName, lastName: $lastName, birthDate: $birthDate, gender: $gender, country: $country, termsAccepted: $termsAccepted, termsAcceptedAt: $termsAcceptedAt, avatarKey: $avatarKey, avatarUpdatedAt: $avatarUpdatedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $UserProfileApiModelCopyWith<$Res>  {
  factory $UserProfileApiModelCopyWith(UserProfileApiModel value, $Res Function(UserProfileApiModel) _then) = _$UserProfileApiModelCopyWithImpl;
@useResult
$Res call({
 String userId, String firstName, String lastName, String birthDate, String gender, String country, bool termsAccepted, DateTime termsAcceptedAt, String? avatarKey, DateTime? avatarUpdatedAt, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$UserProfileApiModelCopyWithImpl<$Res>
    implements $UserProfileApiModelCopyWith<$Res> {
  _$UserProfileApiModelCopyWithImpl(this._self, this._then);

  final UserProfileApiModel _self;
  final $Res Function(UserProfileApiModel) _then;

/// Create a copy of UserProfileApiModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? firstName = null,Object? lastName = null,Object? birthDate = null,Object? gender = null,Object? country = null,Object? termsAccepted = null,Object? termsAcceptedAt = null,Object? avatarKey = freezed,Object? avatarUpdatedAt = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,termsAccepted: null == termsAccepted ? _self.termsAccepted : termsAccepted // ignore: cast_nullable_to_non_nullable
as bool,termsAcceptedAt: null == termsAcceptedAt ? _self.termsAcceptedAt : termsAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime,avatarKey: freezed == avatarKey ? _self.avatarKey : avatarKey // ignore: cast_nullable_to_non_nullable
as String?,avatarUpdatedAt: freezed == avatarUpdatedAt ? _self.avatarUpdatedAt : avatarUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [UserProfileApiModel].
extension UserProfileApiModelPatterns on UserProfileApiModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserProfileApiModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserProfileApiModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserProfileApiModel value)  $default,){
final _that = this;
switch (_that) {
case _UserProfileApiModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserProfileApiModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserProfileApiModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String firstName,  String lastName,  String birthDate,  String gender,  String country,  bool termsAccepted,  DateTime termsAcceptedAt,  String? avatarKey,  DateTime? avatarUpdatedAt,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserProfileApiModel() when $default != null:
return $default(_that.userId,_that.firstName,_that.lastName,_that.birthDate,_that.gender,_that.country,_that.termsAccepted,_that.termsAcceptedAt,_that.avatarKey,_that.avatarUpdatedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String firstName,  String lastName,  String birthDate,  String gender,  String country,  bool termsAccepted,  DateTime termsAcceptedAt,  String? avatarKey,  DateTime? avatarUpdatedAt,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _UserProfileApiModel():
return $default(_that.userId,_that.firstName,_that.lastName,_that.birthDate,_that.gender,_that.country,_that.termsAccepted,_that.termsAcceptedAt,_that.avatarKey,_that.avatarUpdatedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String firstName,  String lastName,  String birthDate,  String gender,  String country,  bool termsAccepted,  DateTime termsAcceptedAt,  String? avatarKey,  DateTime? avatarUpdatedAt,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _UserProfileApiModel() when $default != null:
return $default(_that.userId,_that.firstName,_that.lastName,_that.birthDate,_that.gender,_that.country,_that.termsAccepted,_that.termsAcceptedAt,_that.avatarKey,_that.avatarUpdatedAt,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserProfileApiModel implements UserProfileApiModel {
  const _UserProfileApiModel({required this.userId, required this.firstName, required this.lastName, required this.birthDate, required this.gender, required this.country, required this.termsAccepted, required this.termsAcceptedAt, this.avatarKey, this.avatarUpdatedAt, required this.createdAt, required this.updatedAt});
  factory _UserProfileApiModel.fromJson(Map<String, dynamic> json) => _$UserProfileApiModelFromJson(json);

@override final  String userId;
@override final  String firstName;
@override final  String lastName;
@override final  String birthDate;
@override final  String gender;
@override final  String country;
@override final  bool termsAccepted;
@override final  DateTime termsAcceptedAt;
@override final  String? avatarKey;
@override final  DateTime? avatarUpdatedAt;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of UserProfileApiModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserProfileApiModelCopyWith<_UserProfileApiModel> get copyWith => __$UserProfileApiModelCopyWithImpl<_UserProfileApiModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserProfileApiModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserProfileApiModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.country, country) || other.country == country)&&(identical(other.termsAccepted, termsAccepted) || other.termsAccepted == termsAccepted)&&(identical(other.termsAcceptedAt, termsAcceptedAt) || other.termsAcceptedAt == termsAcceptedAt)&&(identical(other.avatarKey, avatarKey) || other.avatarKey == avatarKey)&&(identical(other.avatarUpdatedAt, avatarUpdatedAt) || other.avatarUpdatedAt == avatarUpdatedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,firstName,lastName,birthDate,gender,country,termsAccepted,termsAcceptedAt,avatarKey,avatarUpdatedAt,createdAt,updatedAt);

@override
String toString() {
  return 'UserProfileApiModel(userId: $userId, firstName: $firstName, lastName: $lastName, birthDate: $birthDate, gender: $gender, country: $country, termsAccepted: $termsAccepted, termsAcceptedAt: $termsAcceptedAt, avatarKey: $avatarKey, avatarUpdatedAt: $avatarUpdatedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$UserProfileApiModelCopyWith<$Res> implements $UserProfileApiModelCopyWith<$Res> {
  factory _$UserProfileApiModelCopyWith(_UserProfileApiModel value, $Res Function(_UserProfileApiModel) _then) = __$UserProfileApiModelCopyWithImpl;
@override @useResult
$Res call({
 String userId, String firstName, String lastName, String birthDate, String gender, String country, bool termsAccepted, DateTime termsAcceptedAt, String? avatarKey, DateTime? avatarUpdatedAt, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$UserProfileApiModelCopyWithImpl<$Res>
    implements _$UserProfileApiModelCopyWith<$Res> {
  __$UserProfileApiModelCopyWithImpl(this._self, this._then);

  final _UserProfileApiModel _self;
  final $Res Function(_UserProfileApiModel) _then;

/// Create a copy of UserProfileApiModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? firstName = null,Object? lastName = null,Object? birthDate = null,Object? gender = null,Object? country = null,Object? termsAccepted = null,Object? termsAcceptedAt = null,Object? avatarKey = freezed,Object? avatarUpdatedAt = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_UserProfileApiModel(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,termsAccepted: null == termsAccepted ? _self.termsAccepted : termsAccepted // ignore: cast_nullable_to_non_nullable
as bool,termsAcceptedAt: null == termsAcceptedAt ? _self.termsAcceptedAt : termsAcceptedAt // ignore: cast_nullable_to_non_nullable
as DateTime,avatarKey: freezed == avatarKey ? _self.avatarKey : avatarKey // ignore: cast_nullable_to_non_nullable
as String?,avatarUpdatedAt: freezed == avatarUpdatedAt ? _self.avatarUpdatedAt : avatarUpdatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
