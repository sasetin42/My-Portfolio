// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CourseEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseEvent()';
}


}

/// @nodoc
class $CourseEventCopyWith<$Res>  {
$CourseEventCopyWith(CourseEvent _, $Res Function(CourseEvent) __);
}


/// Adds pattern-matching-related methods to [CourseEvent].
extension CourseEventPatterns on CourseEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _GetAllCourses value)?  getAllCourses,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetAllCourses() when getAllCourses != null:
return getAllCourses(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _GetAllCourses value)  getAllCourses,}){
final _that = this;
switch (_that) {
case _GetAllCourses():
return getAllCourses(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _GetAllCourses value)?  getAllCourses,}){
final _that = this;
switch (_that) {
case _GetAllCourses() when getAllCourses != null:
return getAllCourses(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getAllCourses,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetAllCourses() when getAllCourses != null:
return getAllCourses();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getAllCourses,}) {final _that = this;
switch (_that) {
case _GetAllCourses():
return getAllCourses();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getAllCourses,}) {final _that = this;
switch (_that) {
case _GetAllCourses() when getAllCourses != null:
return getAllCourses();case _:
  return null;

}
}

}

/// @nodoc


class _GetAllCourses implements CourseEvent {
  const _GetAllCourses();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetAllCourses);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CourseEvent.getAllCourses()';
}


}





/// @nodoc
mixin _$CourseState {

 List<Course> get allCourses; OperationStatus get statusAllCourses; String? get errorMessage;
/// Create a copy of CourseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CourseStateCopyWith<CourseState> get copyWith => _$CourseStateCopyWithImpl<CourseState>(this as CourseState, _$identity);

  /// Serializes this CourseState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CourseState&&const DeepCollectionEquality().equals(other.allCourses, allCourses)&&(identical(other.statusAllCourses, statusAllCourses) || other.statusAllCourses == statusAllCourses)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(allCourses),statusAllCourses,errorMessage);

@override
String toString() {
  return 'CourseState(allCourses: $allCourses, statusAllCourses: $statusAllCourses, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $CourseStateCopyWith<$Res>  {
  factory $CourseStateCopyWith(CourseState value, $Res Function(CourseState) _then) = _$CourseStateCopyWithImpl;
@useResult
$Res call({
 List<Course> allCourses, OperationStatus statusAllCourses, String? errorMessage
});




}
/// @nodoc
class _$CourseStateCopyWithImpl<$Res>
    implements $CourseStateCopyWith<$Res> {
  _$CourseStateCopyWithImpl(this._self, this._then);

  final CourseState _self;
  final $Res Function(CourseState) _then;

/// Create a copy of CourseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allCourses = null,Object? statusAllCourses = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
allCourses: null == allCourses ? _self.allCourses : allCourses // ignore: cast_nullable_to_non_nullable
as List<Course>,statusAllCourses: null == statusAllCourses ? _self.statusAllCourses : statusAllCourses // ignore: cast_nullable_to_non_nullable
as OperationStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CourseState].
extension CourseStatePatterns on CourseState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CourseState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CourseState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CourseState value)  $default,){
final _that = this;
switch (_that) {
case _CourseState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CourseState value)?  $default,){
final _that = this;
switch (_that) {
case _CourseState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Course> allCourses,  OperationStatus statusAllCourses,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CourseState() when $default != null:
return $default(_that.allCourses,_that.statusAllCourses,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Course> allCourses,  OperationStatus statusAllCourses,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CourseState():
return $default(_that.allCourses,_that.statusAllCourses,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Course> allCourses,  OperationStatus statusAllCourses,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CourseState() when $default != null:
return $default(_that.allCourses,_that.statusAllCourses,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CourseState implements CourseState {
  const _CourseState({final  List<Course> allCourses = const [], this.statusAllCourses = OperationStatus.initial, this.errorMessage}): _allCourses = allCourses;
  factory _CourseState.fromJson(Map<String, dynamic> json) => _$CourseStateFromJson(json);

 final  List<Course> _allCourses;
@override@JsonKey() List<Course> get allCourses {
  if (_allCourses is EqualUnmodifiableListView) return _allCourses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allCourses);
}

@override@JsonKey() final  OperationStatus statusAllCourses;
@override final  String? errorMessage;

/// Create a copy of CourseState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CourseStateCopyWith<_CourseState> get copyWith => __$CourseStateCopyWithImpl<_CourseState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CourseStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CourseState&&const DeepCollectionEquality().equals(other._allCourses, _allCourses)&&(identical(other.statusAllCourses, statusAllCourses) || other.statusAllCourses == statusAllCourses)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_allCourses),statusAllCourses,errorMessage);

@override
String toString() {
  return 'CourseState(allCourses: $allCourses, statusAllCourses: $statusAllCourses, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CourseStateCopyWith<$Res> implements $CourseStateCopyWith<$Res> {
  factory _$CourseStateCopyWith(_CourseState value, $Res Function(_CourseState) _then) = __$CourseStateCopyWithImpl;
@override @useResult
$Res call({
 List<Course> allCourses, OperationStatus statusAllCourses, String? errorMessage
});




}
/// @nodoc
class __$CourseStateCopyWithImpl<$Res>
    implements _$CourseStateCopyWith<$Res> {
  __$CourseStateCopyWithImpl(this._self, this._then);

  final _CourseState _self;
  final $Res Function(_CourseState) _then;

/// Create a copy of CourseState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allCourses = null,Object? statusAllCourses = null,Object? errorMessage = freezed,}) {
  return _then(_CourseState(
allCourses: null == allCourses ? _self._allCourses : allCourses // ignore: cast_nullable_to_non_nullable
as List<Course>,statusAllCourses: null == statusAllCourses ? _self.statusAllCourses : statusAllCourses // ignore: cast_nullable_to_non_nullable
as OperationStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
