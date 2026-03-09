// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_api_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CourseApiModel {

@JsonKey(name: "course_id") int get courseId; String get title; String get description; String get level;// easy | medium | hard
 TeacherApiModel get teacher;@JsonKey(name: "header_url") String get headerUrl; int get capacity;@JsonKey(name: "enrolled_count") int get enrolledCount; String get status;// open | closed
 double get price; String get currency; List<String> get schedules;
/// Create a copy of CourseApiModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseApiModelCopyWith<CourseApiModel> get copyWith => _$CourseApiModelCopyWithImpl<CourseApiModel>(this as CourseApiModel, _$identity);

  /// Serializes this CourseApiModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseApiModel&&(identical(other.courseId, courseId) || other.courseId == courseId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.level, level) || other.level == level)&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.headerUrl, headerUrl) || other.headerUrl == headerUrl)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.enrolledCount, enrolledCount) || other.enrolledCount == enrolledCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.price, price) || other.price == price)&&(identical(other.currency, currency) || other.currency == currency)&&const DeepCollectionEquality().equals(other.schedules, schedules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,courseId,title,description,level,teacher,headerUrl,capacity,enrolledCount,status,price,currency,const DeepCollectionEquality().hash(schedules));

@override
String toString() {
  return 'CourseApiModel(courseId: $courseId, title: $title, description: $description, level: $level, teacher: $teacher, headerUrl: $headerUrl, capacity: $capacity, enrolledCount: $enrolledCount, status: $status, price: $price, currency: $currency, schedules: $schedules)';
}


}

/// @nodoc
abstract mixin class $CourseApiModelCopyWith<$Res>  {
  factory $CourseApiModelCopyWith(CourseApiModel value, $Res Function(CourseApiModel) _then) = _$CourseApiModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: "course_id") int courseId, String title, String description, String level, TeacherApiModel teacher,@JsonKey(name: "header_url") String headerUrl, int capacity,@JsonKey(name: "enrolled_count") int enrolledCount, String status, double price, String currency, List<String> schedules
});


$TeacherApiModelCopyWith<$Res> get teacher;

}
/// @nodoc
class _$CourseApiModelCopyWithImpl<$Res>
    implements $CourseApiModelCopyWith<$Res> {
  _$CourseApiModelCopyWithImpl(this._self, this._then);

  final CourseApiModel _self;
  final $Res Function(CourseApiModel) _then;

/// Create a copy of CourseApiModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? courseId = null,Object? title = null,Object? description = null,Object? level = null,Object? teacher = null,Object? headerUrl = null,Object? capacity = null,Object? enrolledCount = null,Object? status = null,Object? price = null,Object? currency = null,Object? schedules = null,}) {
  return _then(_self.copyWith(
courseId: null == courseId ? _self.courseId : courseId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,teacher: null == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as TeacherApiModel,headerUrl: null == headerUrl ? _self.headerUrl : headerUrl // ignore: cast_nullable_to_non_nullable
as String,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,enrolledCount: null == enrolledCount ? _self.enrolledCount : enrolledCount // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,schedules: null == schedules ? _self.schedules : schedules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of CourseApiModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeacherApiModelCopyWith<$Res> get teacher {
  
  return $TeacherApiModelCopyWith<$Res>(_self.teacher, (value) {
    return _then(_self.copyWith(teacher: value));
  });
}
}


/// Adds pattern-matching-related methods to [CourseApiModel].
extension CourseApiModelPatterns on CourseApiModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourseApiModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourseApiModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourseApiModel value)  $default,){
final _that = this;
switch (_that) {
case _CourseApiModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourseApiModel value)?  $default,){
final _that = this;
switch (_that) {
case _CourseApiModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: "course_id")  int courseId,  String title,  String description,  String level,  TeacherApiModel teacher, @JsonKey(name: "header_url")  String headerUrl,  int capacity, @JsonKey(name: "enrolled_count")  int enrolledCount,  String status,  double price,  String currency,  List<String> schedules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourseApiModel() when $default != null:
return $default(_that.courseId,_that.title,_that.description,_that.level,_that.teacher,_that.headerUrl,_that.capacity,_that.enrolledCount,_that.status,_that.price,_that.currency,_that.schedules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: "course_id")  int courseId,  String title,  String description,  String level,  TeacherApiModel teacher, @JsonKey(name: "header_url")  String headerUrl,  int capacity, @JsonKey(name: "enrolled_count")  int enrolledCount,  String status,  double price,  String currency,  List<String> schedules)  $default,) {final _that = this;
switch (_that) {
case _CourseApiModel():
return $default(_that.courseId,_that.title,_that.description,_that.level,_that.teacher,_that.headerUrl,_that.capacity,_that.enrolledCount,_that.status,_that.price,_that.currency,_that.schedules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: "course_id")  int courseId,  String title,  String description,  String level,  TeacherApiModel teacher, @JsonKey(name: "header_url")  String headerUrl,  int capacity, @JsonKey(name: "enrolled_count")  int enrolledCount,  String status,  double price,  String currency,  List<String> schedules)?  $default,) {final _that = this;
switch (_that) {
case _CourseApiModel() when $default != null:
return $default(_that.courseId,_that.title,_that.description,_that.level,_that.teacher,_that.headerUrl,_that.capacity,_that.enrolledCount,_that.status,_that.price,_that.currency,_that.schedules);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CourseApiModel implements CourseApiModel {
  const _CourseApiModel({@JsonKey(name: "course_id") required this.courseId, required this.title, required this.description, required this.level, required this.teacher, @JsonKey(name: "header_url") required this.headerUrl, required this.capacity, @JsonKey(name: "enrolled_count") required this.enrolledCount, required this.status, required this.price, required this.currency, required final  List<String> schedules}): _schedules = schedules;
  factory _CourseApiModel.fromJson(Map<String, dynamic> json) => _$CourseApiModelFromJson(json);

@override@JsonKey(name: "course_id") final  int courseId;
@override final  String title;
@override final  String description;
@override final  String level;
// easy | medium | hard
@override final  TeacherApiModel teacher;
@override@JsonKey(name: "header_url") final  String headerUrl;
@override final  int capacity;
@override@JsonKey(name: "enrolled_count") final  int enrolledCount;
@override final  String status;
// open | closed
@override final  double price;
@override final  String currency;
 final  List<String> _schedules;
@override List<String> get schedules {
  if (_schedules is EqualUnmodifiableListView) return _schedules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_schedules);
}


/// Create a copy of CourseApiModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseApiModelCopyWith<_CourseApiModel> get copyWith => __$CourseApiModelCopyWithImpl<_CourseApiModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CourseApiModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourseApiModel&&(identical(other.courseId, courseId) || other.courseId == courseId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.level, level) || other.level == level)&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.headerUrl, headerUrl) || other.headerUrl == headerUrl)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.enrolledCount, enrolledCount) || other.enrolledCount == enrolledCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.price, price) || other.price == price)&&(identical(other.currency, currency) || other.currency == currency)&&const DeepCollectionEquality().equals(other._schedules, _schedules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,courseId,title,description,level,teacher,headerUrl,capacity,enrolledCount,status,price,currency,const DeepCollectionEquality().hash(_schedules));

@override
String toString() {
  return 'CourseApiModel(courseId: $courseId, title: $title, description: $description, level: $level, teacher: $teacher, headerUrl: $headerUrl, capacity: $capacity, enrolledCount: $enrolledCount, status: $status, price: $price, currency: $currency, schedules: $schedules)';
}


}

/// @nodoc
abstract mixin class _$CourseApiModelCopyWith<$Res> implements $CourseApiModelCopyWith<$Res> {
  factory _$CourseApiModelCopyWith(_CourseApiModel value, $Res Function(_CourseApiModel) _then) = __$CourseApiModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: "course_id") int courseId, String title, String description, String level, TeacherApiModel teacher,@JsonKey(name: "header_url") String headerUrl, int capacity,@JsonKey(name: "enrolled_count") int enrolledCount, String status, double price, String currency, List<String> schedules
});


@override $TeacherApiModelCopyWith<$Res> get teacher;

}
/// @nodoc
class __$CourseApiModelCopyWithImpl<$Res>
    implements _$CourseApiModelCopyWith<$Res> {
  __$CourseApiModelCopyWithImpl(this._self, this._then);

  final _CourseApiModel _self;
  final $Res Function(_CourseApiModel) _then;

/// Create a copy of CourseApiModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? courseId = null,Object? title = null,Object? description = null,Object? level = null,Object? teacher = null,Object? headerUrl = null,Object? capacity = null,Object? enrolledCount = null,Object? status = null,Object? price = null,Object? currency = null,Object? schedules = null,}) {
  return _then(_CourseApiModel(
courseId: null == courseId ? _self.courseId : courseId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,teacher: null == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as TeacherApiModel,headerUrl: null == headerUrl ? _self.headerUrl : headerUrl // ignore: cast_nullable_to_non_nullable
as String,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,enrolledCount: null == enrolledCount ? _self.enrolledCount : enrolledCount // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,schedules: null == schedules ? _self._schedules : schedules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of CourseApiModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeacherApiModelCopyWith<$Res> get teacher {
  
  return $TeacherApiModelCopyWith<$Res>(_self.teacher, (value) {
    return _then(_self.copyWith(teacher: value));
  });
}
}

// dart format on
