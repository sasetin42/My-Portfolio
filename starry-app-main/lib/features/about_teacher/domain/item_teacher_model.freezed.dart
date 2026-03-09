// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'item_teacher_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ItemTeacherModel {

 String get firstName; String get lastName; String get birthDate; String get country; bool get termsAccepted;
/// Create a copy of ItemTeacherModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemTeacherModelCopyWith<ItemTeacherModel> get copyWith => _$ItemTeacherModelCopyWithImpl<ItemTeacherModel>(this as ItemTeacherModel, _$identity);

  /// Serializes this ItemTeacherModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemTeacherModel&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.country, country) || other.country == country)&&(identical(other.termsAccepted, termsAccepted) || other.termsAccepted == termsAccepted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,firstName,lastName,birthDate,country,termsAccepted);

@override
String toString() {
  return 'ItemTeacherModel(firstName: $firstName, lastName: $lastName, birthDate: $birthDate, country: $country, termsAccepted: $termsAccepted)';
}


}

/// @nodoc
abstract mixin class $ItemTeacherModelCopyWith<$Res>  {
  factory $ItemTeacherModelCopyWith(ItemTeacherModel value, $Res Function(ItemTeacherModel) _then) = _$ItemTeacherModelCopyWithImpl;
@useResult
$Res call({
 String firstName, String lastName, String birthDate, String country, bool termsAccepted
});




}
/// @nodoc
class _$ItemTeacherModelCopyWithImpl<$Res>
    implements $ItemTeacherModelCopyWith<$Res> {
  _$ItemTeacherModelCopyWithImpl(this._self, this._then);

  final ItemTeacherModel _self;
  final $Res Function(ItemTeacherModel) _then;

/// Create a copy of ItemTeacherModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? firstName = null,Object? lastName = null,Object? birthDate = null,Object? country = null,Object? termsAccepted = null,}) {
  return _then(_self.copyWith(
firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,termsAccepted: null == termsAccepted ? _self.termsAccepted : termsAccepted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ItemTeacherModel].
extension ItemTeacherModelPatterns on ItemTeacherModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ItemTeacherModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ItemTeacherModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ItemTeacherModel value)  $default,){
final _that = this;
switch (_that) {
case _ItemTeacherModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ItemTeacherModel value)?  $default,){
final _that = this;
switch (_that) {
case _ItemTeacherModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String firstName,  String lastName,  String birthDate,  String country,  bool termsAccepted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ItemTeacherModel() when $default != null:
return $default(_that.firstName,_that.lastName,_that.birthDate,_that.country,_that.termsAccepted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String firstName,  String lastName,  String birthDate,  String country,  bool termsAccepted)  $default,) {final _that = this;
switch (_that) {
case _ItemTeacherModel():
return $default(_that.firstName,_that.lastName,_that.birthDate,_that.country,_that.termsAccepted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String firstName,  String lastName,  String birthDate,  String country,  bool termsAccepted)?  $default,) {final _that = this;
switch (_that) {
case _ItemTeacherModel() when $default != null:
return $default(_that.firstName,_that.lastName,_that.birthDate,_that.country,_that.termsAccepted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ItemTeacherModel implements ItemTeacherModel {
  const _ItemTeacherModel({required this.firstName, required this.lastName, required this.birthDate, required this.country, required this.termsAccepted});
  factory _ItemTeacherModel.fromJson(Map<String, dynamic> json) => _$ItemTeacherModelFromJson(json);

@override final  String firstName;
@override final  String lastName;
@override final  String birthDate;
@override final  String country;
@override final  bool termsAccepted;

/// Create a copy of ItemTeacherModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ItemTeacherModelCopyWith<_ItemTeacherModel> get copyWith => __$ItemTeacherModelCopyWithImpl<_ItemTeacherModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ItemTeacherModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ItemTeacherModel&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.country, country) || other.country == country)&&(identical(other.termsAccepted, termsAccepted) || other.termsAccepted == termsAccepted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,firstName,lastName,birthDate,country,termsAccepted);

@override
String toString() {
  return 'ItemTeacherModel(firstName: $firstName, lastName: $lastName, birthDate: $birthDate, country: $country, termsAccepted: $termsAccepted)';
}


}

/// @nodoc
abstract mixin class _$ItemTeacherModelCopyWith<$Res> implements $ItemTeacherModelCopyWith<$Res> {
  factory _$ItemTeacherModelCopyWith(_ItemTeacherModel value, $Res Function(_ItemTeacherModel) _then) = __$ItemTeacherModelCopyWithImpl;
@override @useResult
$Res call({
 String firstName, String lastName, String birthDate, String country, bool termsAccepted
});




}
/// @nodoc
class __$ItemTeacherModelCopyWithImpl<$Res>
    implements _$ItemTeacherModelCopyWith<$Res> {
  __$ItemTeacherModelCopyWithImpl(this._self, this._then);

  final _ItemTeacherModel _self;
  final $Res Function(_ItemTeacherModel) _then;

/// Create a copy of ItemTeacherModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? firstName = null,Object? lastName = null,Object? birthDate = null,Object? country = null,Object? termsAccepted = null,}) {
  return _then(_ItemTeacherModel(
firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: null == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,termsAccepted: null == termsAccepted ? _self.termsAccepted : termsAccepted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
