// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teacher_api_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeacherApiModel {

@JsonKey(name: "id") int get teacherId;@JsonKey(name: "full_name") String get teacherFullName;@JsonKey(name: "avatar_url") String get avatarUrl; String? get bio;@JsonKey(name: "courses_count") int? get countCourse;@JsonKey(name: "rating") double? get ratings;
/// Create a copy of TeacherApiModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeacherApiModelCopyWith<TeacherApiModel> get copyWith => _$TeacherApiModelCopyWithImpl<TeacherApiModel>(this as TeacherApiModel, _$identity);

  /// Serializes this TeacherApiModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherApiModel&&(identical(other.teacherId, teacherId) || other.teacherId == teacherId)&&(identical(other.teacherFullName, teacherFullName) || other.teacherFullName == teacherFullName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.countCourse, countCourse) || other.countCourse == countCourse)&&(identical(other.ratings, ratings) || other.ratings == ratings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,teacherId,teacherFullName,avatarUrl,bio,countCourse,ratings);

@override
String toString() {
  return 'TeacherApiModel(teacherId: $teacherId, teacherFullName: $teacherFullName, avatarUrl: $avatarUrl, bio: $bio, countCourse: $countCourse, ratings: $ratings)';
}


}

/// @nodoc
abstract mixin class $TeacherApiModelCopyWith<$Res>  {
  factory $TeacherApiModelCopyWith(TeacherApiModel value, $Res Function(TeacherApiModel) _then) = _$TeacherApiModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "id") int teacherId,@JsonKey(name: "full_name") String teacherFullName,@JsonKey(name: "avatar_url") String avatarUrl, String? bio,@JsonKey(name: "courses_count") int? countCourse,@JsonKey(name: "rating") double? ratings
});




}
/// @nodoc
class _$TeacherApiModelCopyWithImpl<$Res>
    implements $TeacherApiModelCopyWith<$Res> {
  _$TeacherApiModelCopyWithImpl(this._self, this._then);

  final TeacherApiModel _self;
  final $Res Function(TeacherApiModel) _then;

/// Create a copy of TeacherApiModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? teacherId = null,Object? teacherFullName = null,Object? avatarUrl = null,Object? bio = freezed,Object? countCourse = freezed,Object? ratings = freezed,}) {
  return _then(_self.copyWith(
teacherId: null == teacherId ? _self.teacherId : teacherId // ignore: cast_nullable_to_non_nullable
as int,teacherFullName: null == teacherFullName ? _self.teacherFullName : teacherFullName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: null == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,countCourse: freezed == countCourse ? _self.countCourse : countCourse // ignore: cast_nullable_to_non_nullable
as int?,ratings: freezed == ratings ? _self.ratings : ratings // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [TeacherApiModel].
extension TeacherApiModelPatterns on TeacherApiModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeacherApiModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeacherApiModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeacherApiModel value)  $default,){
final _that = this;
switch (_that) {
case _TeacherApiModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeacherApiModel value)?  $default,){
final _that = this;
switch (_that) {
case _TeacherApiModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "id")  int teacherId, @JsonKey(name: "full_name")  String teacherFullName, @JsonKey(name: "avatar_url")  String avatarUrl,  String? bio, @JsonKey(name: "courses_count")  int? countCourse, @JsonKey(name: "rating")  double? ratings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeacherApiModel() when $default != null:
return $default(_that.teacherId,_that.teacherFullName,_that.avatarUrl,_that.bio,_that.countCourse,_that.ratings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "id")  int teacherId, @JsonKey(name: "full_name")  String teacherFullName, @JsonKey(name: "avatar_url")  String avatarUrl,  String? bio, @JsonKey(name: "courses_count")  int? countCourse, @JsonKey(name: "rating")  double? ratings)  $default,) {final _that = this;
switch (_that) {
case _TeacherApiModel():
return $default(_that.teacherId,_that.teacherFullName,_that.avatarUrl,_that.bio,_that.countCourse,_that.ratings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "id")  int teacherId, @JsonKey(name: "full_name")  String teacherFullName, @JsonKey(name: "avatar_url")  String avatarUrl,  String? bio, @JsonKey(name: "courses_count")  int? countCourse, @JsonKey(name: "rating")  double? ratings)?  $default,) {final _that = this;
switch (_that) {
case _TeacherApiModel() when $default != null:
return $default(_that.teacherId,_that.teacherFullName,_that.avatarUrl,_that.bio,_that.countCourse,_that.ratings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeacherApiModel implements TeacherApiModel {
  const _TeacherApiModel({@JsonKey(name: "id") required this.teacherId, @JsonKey(name: "full_name") required this.teacherFullName, @JsonKey(name: "avatar_url") required this.avatarUrl, this.bio, @JsonKey(name: "courses_count") this.countCourse, @JsonKey(name: "rating") this.ratings});
  factory _TeacherApiModel.fromJson(Map<String, dynamic> json) => _$TeacherApiModelFromJson(json);

@override@JsonKey(name: "id") final  int teacherId;
@override@JsonKey(name: "full_name") final  String teacherFullName;
@override@JsonKey(name: "avatar_url") final  String avatarUrl;
@override final  String? bio;
@override@JsonKey(name: "courses_count") final  int? countCourse;
@override@JsonKey(name: "rating") final  double? ratings;

/// Create a copy of TeacherApiModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeacherApiModelCopyWith<_TeacherApiModel> get copyWith => __$TeacherApiModelCopyWithImpl<_TeacherApiModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeacherApiModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeacherApiModel&&(identical(other.teacherId, teacherId) || other.teacherId == teacherId)&&(identical(other.teacherFullName, teacherFullName) || other.teacherFullName == teacherFullName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.countCourse, countCourse) || other.countCourse == countCourse)&&(identical(other.ratings, ratings) || other.ratings == ratings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,teacherId,teacherFullName,avatarUrl,bio,countCourse,ratings);

@override
String toString() {
  return 'TeacherApiModel(teacherId: $teacherId, teacherFullName: $teacherFullName, avatarUrl: $avatarUrl, bio: $bio, countCourse: $countCourse, ratings: $ratings)';
}


}

/// @nodoc
abstract mixin class _$TeacherApiModelCopyWith<$Res> implements $TeacherApiModelCopyWith<$Res> {
  factory _$TeacherApiModelCopyWith(_TeacherApiModel value, $Res Function(_TeacherApiModel) _then) = __$TeacherApiModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "id") int teacherId,@JsonKey(name: "full_name") String teacherFullName,@JsonKey(name: "avatar_url") String avatarUrl, String? bio,@JsonKey(name: "courses_count") int? countCourse,@JsonKey(name: "rating") double? ratings
});




}
/// @nodoc
class __$TeacherApiModelCopyWithImpl<$Res>
    implements _$TeacherApiModelCopyWith<$Res> {
  __$TeacherApiModelCopyWithImpl(this._self, this._then);

  final _TeacherApiModel _self;
  final $Res Function(_TeacherApiModel) _then;

/// Create a copy of TeacherApiModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? teacherId = null,Object? teacherFullName = null,Object? avatarUrl = null,Object? bio = freezed,Object? countCourse = freezed,Object? ratings = freezed,}) {
  return _then(_TeacherApiModel(
teacherId: null == teacherId ? _self.teacherId : teacherId // ignore: cast_nullable_to_non_nullable
as int,teacherFullName: null == teacherFullName ? _self.teacherFullName : teacherFullName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: null == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,countCourse: freezed == countCourse ? _self.countCourse : countCourse // ignore: cast_nullable_to_non_nullable
as int?,ratings: freezed == ratings ? _self.ratings : ratings // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
