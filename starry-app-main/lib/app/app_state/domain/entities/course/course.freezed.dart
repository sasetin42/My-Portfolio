// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Course {

 int get courseId; String get title; String get description; String get headerUrl; Teacher get teacher; int get capacity; CourseLevel get level; double get price; List<DateTime?> get schedule;
/// Create a copy of Course
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseCopyWith<Course> get copyWith => _$CourseCopyWithImpl<Course>(this as Course, _$identity);

  /// Serializes this Course to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Course&&(identical(other.courseId, courseId) || other.courseId == courseId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.headerUrl, headerUrl) || other.headerUrl == headerUrl)&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.level, level) || other.level == level)&&(identical(other.price, price) || other.price == price)&&const DeepCollectionEquality().equals(other.schedule, schedule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,courseId,title,description,headerUrl,teacher,capacity,level,price,const DeepCollectionEquality().hash(schedule));

@override
String toString() {
  return 'Course(courseId: $courseId, title: $title, description: $description, headerUrl: $headerUrl, teacher: $teacher, capacity: $capacity, level: $level, price: $price, schedule: $schedule)';
}


}

/// @nodoc
abstract mixin class $CourseCopyWith<$Res>  {
  factory $CourseCopyWith(Course value, $Res Function(Course) _then) = _$CourseCopyWithImpl;
@useResult
$Res call({
 int courseId, String title, String description, String headerUrl, Teacher teacher, int capacity, CourseLevel level, double price, List<DateTime?> schedule
});


$TeacherCopyWith<$Res> get teacher;

}
/// @nodoc
class _$CourseCopyWithImpl<$Res>
    implements $CourseCopyWith<$Res> {
  _$CourseCopyWithImpl(this._self, this._then);

  final Course _self;
  final $Res Function(Course) _then;

/// Create a copy of Course
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? courseId = null,Object? title = null,Object? description = null,Object? headerUrl = null,Object? teacher = null,Object? capacity = null,Object? level = null,Object? price = null,Object? schedule = null,}) {
  return _then(_self.copyWith(
courseId: null == courseId ? _self.courseId : courseId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,headerUrl: null == headerUrl ? _self.headerUrl : headerUrl // ignore: cast_nullable_to_non_nullable
as String,teacher: null == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as Teacher,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as CourseLevel,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,schedule: null == schedule ? _self.schedule : schedule // ignore: cast_nullable_to_non_nullable
as List<DateTime?>,
  ));
}
/// Create a copy of Course
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeacherCopyWith<$Res> get teacher {
  
  return $TeacherCopyWith<$Res>(_self.teacher, (value) {
    return _then(_self.copyWith(teacher: value));
  });
}
}


/// Adds pattern-matching-related methods to [Course].
extension CoursePatterns on Course {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Course value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Course() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Course value)  $default,){
final _that = this;
switch (_that) {
case _Course():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Course value)?  $default,){
final _that = this;
switch (_that) {
case _Course() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int courseId,  String title,  String description,  String headerUrl,  Teacher teacher,  int capacity,  CourseLevel level,  double price,  List<DateTime?> schedule)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Course() when $default != null:
return $default(_that.courseId,_that.title,_that.description,_that.headerUrl,_that.teacher,_that.capacity,_that.level,_that.price,_that.schedule);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int courseId,  String title,  String description,  String headerUrl,  Teacher teacher,  int capacity,  CourseLevel level,  double price,  List<DateTime?> schedule)  $default,) {final _that = this;
switch (_that) {
case _Course():
return $default(_that.courseId,_that.title,_that.description,_that.headerUrl,_that.teacher,_that.capacity,_that.level,_that.price,_that.schedule);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int courseId,  String title,  String description,  String headerUrl,  Teacher teacher,  int capacity,  CourseLevel level,  double price,  List<DateTime?> schedule)?  $default,) {final _that = this;
switch (_that) {
case _Course() when $default != null:
return $default(_that.courseId,_that.title,_that.description,_that.headerUrl,_that.teacher,_that.capacity,_that.level,_that.price,_that.schedule);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Course implements Course {
  const _Course({required this.courseId, required this.title, required this.description, required this.headerUrl, required this.teacher, required this.capacity, required this.level, required this.price, required final  List<DateTime?> schedule}): _schedule = schedule;
  factory _Course.fromJson(Map<String, dynamic> json) => _$CourseFromJson(json);

@override final  int courseId;
@override final  String title;
@override final  String description;
@override final  String headerUrl;
@override final  Teacher teacher;
@override final  int capacity;
@override final  CourseLevel level;
@override final  double price;
 final  List<DateTime?> _schedule;
@override List<DateTime?> get schedule {
  if (_schedule is EqualUnmodifiableListView) return _schedule;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_schedule);
}


/// Create a copy of Course
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseCopyWith<_Course> get copyWith => __$CourseCopyWithImpl<_Course>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CourseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Course&&(identical(other.courseId, courseId) || other.courseId == courseId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.headerUrl, headerUrl) || other.headerUrl == headerUrl)&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.level, level) || other.level == level)&&(identical(other.price, price) || other.price == price)&&const DeepCollectionEquality().equals(other._schedule, _schedule));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,courseId,title,description,headerUrl,teacher,capacity,level,price,const DeepCollectionEquality().hash(_schedule));

@override
String toString() {
  return 'Course(courseId: $courseId, title: $title, description: $description, headerUrl: $headerUrl, teacher: $teacher, capacity: $capacity, level: $level, price: $price, schedule: $schedule)';
}


}

/// @nodoc
abstract mixin class _$CourseCopyWith<$Res> implements $CourseCopyWith<$Res> {
  factory _$CourseCopyWith(_Course value, $Res Function(_Course) _then) = __$CourseCopyWithImpl;
@override @useResult
$Res call({
 int courseId, String title, String description, String headerUrl, Teacher teacher, int capacity, CourseLevel level, double price, List<DateTime?> schedule
});


@override $TeacherCopyWith<$Res> get teacher;

}
/// @nodoc
class __$CourseCopyWithImpl<$Res>
    implements _$CourseCopyWith<$Res> {
  __$CourseCopyWithImpl(this._self, this._then);

  final _Course _self;
  final $Res Function(_Course) _then;

/// Create a copy of Course
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? courseId = null,Object? title = null,Object? description = null,Object? headerUrl = null,Object? teacher = null,Object? capacity = null,Object? level = null,Object? price = null,Object? schedule = null,}) {
  return _then(_Course(
courseId: null == courseId ? _self.courseId : courseId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,headerUrl: null == headerUrl ? _self.headerUrl : headerUrl // ignore: cast_nullable_to_non_nullable
as String,teacher: null == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as Teacher,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as CourseLevel,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,schedule: null == schedule ? _self._schedule : schedule // ignore: cast_nullable_to_non_nullable
as List<DateTime?>,
  ));
}

/// Create a copy of Course
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeacherCopyWith<$Res> get teacher {
  
  return $TeacherCopyWith<$Res>(_self.teacher, (value) {
    return _then(_self.copyWith(teacher: value));
  });
}
}

// dart format on
