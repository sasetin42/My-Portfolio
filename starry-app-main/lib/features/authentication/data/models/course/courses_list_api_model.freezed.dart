// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'courses_list_api_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CoursesListApiModel {

@JsonKey(name: 'course_id') int get courseId; String get title; String get category; String get description; TeacherCardApiModel get teacher;@JsonKey(name: 'header_url') String get headerUrl; int get capacity;@JsonKey(name: 'enrolled_count') int get enrolledCount; String get status; double get price; String get currency; List<String> get schedules;
/// Create a copy of CoursesListApiModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoursesListApiModelCopyWith<CoursesListApiModel> get copyWith => _$CoursesListApiModelCopyWithImpl<CoursesListApiModel>(this as CoursesListApiModel, _$identity);

  /// Serializes this CoursesListApiModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoursesListApiModel&&(identical(other.courseId, courseId) || other.courseId == courseId)&&(identical(other.title, title) || other.title == title)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.headerUrl, headerUrl) || other.headerUrl == headerUrl)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.enrolledCount, enrolledCount) || other.enrolledCount == enrolledCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.price, price) || other.price == price)&&(identical(other.currency, currency) || other.currency == currency)&&const DeepCollectionEquality().equals(other.schedules, schedules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,courseId,title,category,description,teacher,headerUrl,capacity,enrolledCount,status,price,currency,const DeepCollectionEquality().hash(schedules));

@override
String toString() {
  return 'CoursesListApiModel(courseId: $courseId, title: $title, category: $category, description: $description, teacher: $teacher, headerUrl: $headerUrl, capacity: $capacity, enrolledCount: $enrolledCount, status: $status, price: $price, currency: $currency, schedules: $schedules)';
}


}

/// @nodoc
abstract mixin class $CoursesListApiModelCopyWith<$Res>  {
  factory $CoursesListApiModelCopyWith(CoursesListApiModel value, $Res Function(CoursesListApiModel) _then) = _$CoursesListApiModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'course_id') int courseId, String title, String category, String description, TeacherCardApiModel teacher,@JsonKey(name: 'header_url') String headerUrl, int capacity,@JsonKey(name: 'enrolled_count') int enrolledCount, String status, double price, String currency, List<String> schedules
});


$TeacherCardApiModelCopyWith<$Res> get teacher;

}
/// @nodoc
class _$CoursesListApiModelCopyWithImpl<$Res>
    implements $CoursesListApiModelCopyWith<$Res> {
  _$CoursesListApiModelCopyWithImpl(this._self, this._then);

  final CoursesListApiModel _self;
  final $Res Function(CoursesListApiModel) _then;

/// Create a copy of CoursesListApiModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? courseId = null,Object? title = null,Object? category = null,Object? description = null,Object? teacher = null,Object? headerUrl = null,Object? capacity = null,Object? enrolledCount = null,Object? status = null,Object? price = null,Object? currency = null,Object? schedules = null,}) {
  return _then(_self.copyWith(
courseId: null == courseId ? _self.courseId : courseId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,teacher: null == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as TeacherCardApiModel,headerUrl: null == headerUrl ? _self.headerUrl : headerUrl // ignore: cast_nullable_to_non_nullable
as String,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,enrolledCount: null == enrolledCount ? _self.enrolledCount : enrolledCount // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,schedules: null == schedules ? _self.schedules : schedules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}
/// Create a copy of CoursesListApiModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeacherCardApiModelCopyWith<$Res> get teacher {
  
  return $TeacherCardApiModelCopyWith<$Res>(_self.teacher, (value) {
    return _then(_self.copyWith(teacher: value));
  });
}
}


/// Adds pattern-matching-related methods to [CoursesListApiModel].
extension CoursesListApiModelPatterns on CoursesListApiModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoursesListApiModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoursesListApiModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoursesListApiModel value)  $default,){
final _that = this;
switch (_that) {
case _CoursesListApiModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoursesListApiModel value)?  $default,){
final _that = this;
switch (_that) {
case _CoursesListApiModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'course_id')  int courseId,  String title,  String category,  String description,  TeacherCardApiModel teacher, @JsonKey(name: 'header_url')  String headerUrl,  int capacity, @JsonKey(name: 'enrolled_count')  int enrolledCount,  String status,  double price,  String currency,  List<String> schedules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoursesListApiModel() when $default != null:
return $default(_that.courseId,_that.title,_that.category,_that.description,_that.teacher,_that.headerUrl,_that.capacity,_that.enrolledCount,_that.status,_that.price,_that.currency,_that.schedules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'course_id')  int courseId,  String title,  String category,  String description,  TeacherCardApiModel teacher, @JsonKey(name: 'header_url')  String headerUrl,  int capacity, @JsonKey(name: 'enrolled_count')  int enrolledCount,  String status,  double price,  String currency,  List<String> schedules)  $default,) {final _that = this;
switch (_that) {
case _CoursesListApiModel():
return $default(_that.courseId,_that.title,_that.category,_that.description,_that.teacher,_that.headerUrl,_that.capacity,_that.enrolledCount,_that.status,_that.price,_that.currency,_that.schedules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'course_id')  int courseId,  String title,  String category,  String description,  TeacherCardApiModel teacher, @JsonKey(name: 'header_url')  String headerUrl,  int capacity, @JsonKey(name: 'enrolled_count')  int enrolledCount,  String status,  double price,  String currency,  List<String> schedules)?  $default,) {final _that = this;
switch (_that) {
case _CoursesListApiModel() when $default != null:
return $default(_that.courseId,_that.title,_that.category,_that.description,_that.teacher,_that.headerUrl,_that.capacity,_that.enrolledCount,_that.status,_that.price,_that.currency,_that.schedules);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CoursesListApiModel implements CoursesListApiModel {
  const _CoursesListApiModel({@JsonKey(name: 'course_id') required this.courseId, required this.title, required this.category, required this.description, required this.teacher, @JsonKey(name: 'header_url') required this.headerUrl, required this.capacity, @JsonKey(name: 'enrolled_count') required this.enrolledCount, required this.status, required this.price, required this.currency, required final  List<String> schedules}): _schedules = schedules;
  factory _CoursesListApiModel.fromJson(Map<String, dynamic> json) => _$CoursesListApiModelFromJson(json);

@override@JsonKey(name: 'course_id') final  int courseId;
@override final  String title;
@override final  String category;
@override final  String description;
@override final  TeacherCardApiModel teacher;
@override@JsonKey(name: 'header_url') final  String headerUrl;
@override final  int capacity;
@override@JsonKey(name: 'enrolled_count') final  int enrolledCount;
@override final  String status;
@override final  double price;
@override final  String currency;
 final  List<String> _schedules;
@override List<String> get schedules {
  if (_schedules is EqualUnmodifiableListView) return _schedules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_schedules);
}


/// Create a copy of CoursesListApiModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoursesListApiModelCopyWith<_CoursesListApiModel> get copyWith => __$CoursesListApiModelCopyWithImpl<_CoursesListApiModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoursesListApiModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoursesListApiModel&&(identical(other.courseId, courseId) || other.courseId == courseId)&&(identical(other.title, title) || other.title == title)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.teacher, teacher) || other.teacher == teacher)&&(identical(other.headerUrl, headerUrl) || other.headerUrl == headerUrl)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.enrolledCount, enrolledCount) || other.enrolledCount == enrolledCount)&&(identical(other.status, status) || other.status == status)&&(identical(other.price, price) || other.price == price)&&(identical(other.currency, currency) || other.currency == currency)&&const DeepCollectionEquality().equals(other._schedules, _schedules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,courseId,title,category,description,teacher,headerUrl,capacity,enrolledCount,status,price,currency,const DeepCollectionEquality().hash(_schedules));

@override
String toString() {
  return 'CoursesListApiModel(courseId: $courseId, title: $title, category: $category, description: $description, teacher: $teacher, headerUrl: $headerUrl, capacity: $capacity, enrolledCount: $enrolledCount, status: $status, price: $price, currency: $currency, schedules: $schedules)';
}


}

/// @nodoc
abstract mixin class _$CoursesListApiModelCopyWith<$Res> implements $CoursesListApiModelCopyWith<$Res> {
  factory _$CoursesListApiModelCopyWith(_CoursesListApiModel value, $Res Function(_CoursesListApiModel) _then) = __$CoursesListApiModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'course_id') int courseId, String title, String category, String description, TeacherCardApiModel teacher,@JsonKey(name: 'header_url') String headerUrl, int capacity,@JsonKey(name: 'enrolled_count') int enrolledCount, String status, double price, String currency, List<String> schedules
});


@override $TeacherCardApiModelCopyWith<$Res> get teacher;

}
/// @nodoc
class __$CoursesListApiModelCopyWithImpl<$Res>
    implements _$CoursesListApiModelCopyWith<$Res> {
  __$CoursesListApiModelCopyWithImpl(this._self, this._then);

  final _CoursesListApiModel _self;
  final $Res Function(_CoursesListApiModel) _then;

/// Create a copy of CoursesListApiModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? courseId = null,Object? title = null,Object? category = null,Object? description = null,Object? teacher = null,Object? headerUrl = null,Object? capacity = null,Object? enrolledCount = null,Object? status = null,Object? price = null,Object? currency = null,Object? schedules = null,}) {
  return _then(_CoursesListApiModel(
courseId: null == courseId ? _self.courseId : courseId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,teacher: null == teacher ? _self.teacher : teacher // ignore: cast_nullable_to_non_nullable
as TeacherCardApiModel,headerUrl: null == headerUrl ? _self.headerUrl : headerUrl // ignore: cast_nullable_to_non_nullable
as String,capacity: null == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as int,enrolledCount: null == enrolledCount ? _self.enrolledCount : enrolledCount // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,schedules: null == schedules ? _self._schedules : schedules // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

/// Create a copy of CoursesListApiModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeacherCardApiModelCopyWith<$Res> get teacher {
  
  return $TeacherCardApiModelCopyWith<$Res>(_self.teacher, (value) {
    return _then(_self.copyWith(teacher: value));
  });
}
}

// dart format on
