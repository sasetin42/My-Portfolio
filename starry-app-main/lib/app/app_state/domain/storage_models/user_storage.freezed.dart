// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_storage.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserStorageModel {

 User get user; DateTime get lastUpdated;
/// Create a copy of UserStorageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserStorageModelCopyWith<UserStorageModel> get copyWith => _$UserStorageModelCopyWithImpl<UserStorageModel>(this as UserStorageModel, _$identity);

  /// Serializes this UserStorageModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserStorageModel&&(identical(other.user, user) || other.user == user)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,lastUpdated);

@override
String toString() {
  return 'UserStorageModel(user: $user, lastUpdated: $lastUpdated)';
}


}

/// @nodoc
abstract mixin class $UserStorageModelCopyWith<$Res>  {
  factory $UserStorageModelCopyWith(UserStorageModel value, $Res Function(UserStorageModel) _then) = _$UserStorageModelCopyWithImpl;
@useResult
$Res call({
 User user, DateTime lastUpdated
});


$UserCopyWith<$Res> get user;

}
/// @nodoc
class _$UserStorageModelCopyWithImpl<$Res>
    implements $UserStorageModelCopyWith<$Res> {
  _$UserStorageModelCopyWithImpl(this._self, this._then);

  final UserStorageModel _self;
  final $Res Function(UserStorageModel) _then;

/// Create a copy of UserStorageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = null,Object? lastUpdated = null,}) {
  return _then(_self.copyWith(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User,lastUpdated: null == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of UserStorageModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get user {
  
  return $UserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserStorageModel].
extension UserStorageModelPatterns on UserStorageModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserStorageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserStorageModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserStorageModel value)  $default,){
final _that = this;
switch (_that) {
case _UserStorageModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserStorageModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserStorageModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( User user,  DateTime lastUpdated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserStorageModel() when $default != null:
return $default(_that.user,_that.lastUpdated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( User user,  DateTime lastUpdated)  $default,) {final _that = this;
switch (_that) {
case _UserStorageModel():
return $default(_that.user,_that.lastUpdated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( User user,  DateTime lastUpdated)?  $default,) {final _that = this;
switch (_that) {
case _UserStorageModel() when $default != null:
return $default(_that.user,_that.lastUpdated);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserStorageModel implements UserStorageModel {
  const _UserStorageModel({required this.user, required this.lastUpdated});
  factory _UserStorageModel.fromJson(Map<String, dynamic> json) => _$UserStorageModelFromJson(json);

@override final  User user;
@override final  DateTime lastUpdated;

/// Create a copy of UserStorageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserStorageModelCopyWith<_UserStorageModel> get copyWith => __$UserStorageModelCopyWithImpl<_UserStorageModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserStorageModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserStorageModel&&(identical(other.user, user) || other.user == user)&&(identical(other.lastUpdated, lastUpdated) || other.lastUpdated == lastUpdated));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,user,lastUpdated);

@override
String toString() {
  return 'UserStorageModel(user: $user, lastUpdated: $lastUpdated)';
}


}

/// @nodoc
abstract mixin class _$UserStorageModelCopyWith<$Res> implements $UserStorageModelCopyWith<$Res> {
  factory _$UserStorageModelCopyWith(_UserStorageModel value, $Res Function(_UserStorageModel) _then) = __$UserStorageModelCopyWithImpl;
@override @useResult
$Res call({
 User user, DateTime lastUpdated
});


@override $UserCopyWith<$Res> get user;

}
/// @nodoc
class __$UserStorageModelCopyWithImpl<$Res>
    implements _$UserStorageModelCopyWith<$Res> {
  __$UserStorageModelCopyWithImpl(this._self, this._then);

  final _UserStorageModel _self;
  final $Res Function(_UserStorageModel) _then;

/// Create a copy of UserStorageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = null,Object? lastUpdated = null,}) {
  return _then(_UserStorageModel(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User,lastUpdated: null == lastUpdated ? _self.lastUpdated : lastUpdated // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of UserStorageModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserCopyWith<$Res> get user {
  
  return $UserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
