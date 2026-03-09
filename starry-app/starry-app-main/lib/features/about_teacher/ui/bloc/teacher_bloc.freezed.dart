// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'teacher_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TeacherEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherEvent()';
}


}

/// @nodoc
class $TeacherEventCopyWith<$Res>  {
$TeacherEventCopyWith(TeacherEvent _, $Res Function(TeacherEvent) __);
}


/// Adds pattern-matching-related methods to [TeacherEvent].
extension TeacherEventPatterns on TeacherEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _GetAllTeacher value)?  getAllTeacher,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetAllTeacher() when getAllTeacher != null:
return getAllTeacher(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _GetAllTeacher value)  getAllTeacher,}){
final _that = this;
switch (_that) {
case _GetAllTeacher():
return getAllTeacher(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _GetAllTeacher value)?  getAllTeacher,}){
final _that = this;
switch (_that) {
case _GetAllTeacher() when getAllTeacher != null:
return getAllTeacher(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getAllTeacher,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetAllTeacher() when getAllTeacher != null:
return getAllTeacher();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getAllTeacher,}) {final _that = this;
switch (_that) {
case _GetAllTeacher():
return getAllTeacher();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getAllTeacher,}) {final _that = this;
switch (_that) {
case _GetAllTeacher() when getAllTeacher != null:
return getAllTeacher();case _:
  return null;

}
}

}

/// @nodoc


class _GetAllTeacher implements TeacherEvent {
  const _GetAllTeacher();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetAllTeacher);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TeacherEvent.getAllTeacher()';
}


}





/// @nodoc
mixin _$TeacherState {

 List<Teacher> get allTeachers; OperationStatus get statusAllTeacher; String? get errorMessage;
/// Create a copy of TeacherState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeacherStateCopyWith<TeacherState> get copyWith => _$TeacherStateCopyWithImpl<TeacherState>(this as TeacherState, _$identity);

  /// Serializes this TeacherState to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeacherState&&const DeepCollectionEquality().equals(other.allTeachers, allTeachers)&&(identical(other.statusAllTeacher, statusAllTeacher) || other.statusAllTeacher == statusAllTeacher)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(allTeachers),statusAllTeacher,errorMessage);

@override
String toString() {
  return 'TeacherState(allTeachers: $allTeachers, statusAllTeacher: $statusAllTeacher, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $TeacherStateCopyWith<$Res>  {
  factory $TeacherStateCopyWith(TeacherState value, $Res Function(TeacherState) _then) = _$TeacherStateCopyWithImpl;
@useResult
$Res call({
 List<Teacher> allTeachers, OperationStatus statusAllTeacher, String? errorMessage
});




}
/// @nodoc
class _$TeacherStateCopyWithImpl<$Res>
    implements $TeacherStateCopyWith<$Res> {
  _$TeacherStateCopyWithImpl(this._self, this._then);

  final TeacherState _self;
  final $Res Function(TeacherState) _then;

/// Create a copy of TeacherState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allTeachers = null,Object? statusAllTeacher = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
allTeachers: null == allTeachers ? _self.allTeachers : allTeachers // ignore: cast_nullable_to_non_nullable
as List<Teacher>,statusAllTeacher: null == statusAllTeacher ? _self.statusAllTeacher : statusAllTeacher // ignore: cast_nullable_to_non_nullable
as OperationStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TeacherState].
extension TeacherStatePatterns on TeacherState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeacherState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeacherState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeacherState value)  $default,){
final _that = this;
switch (_that) {
case _TeacherState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeacherState value)?  $default,){
final _that = this;
switch (_that) {
case _TeacherState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Teacher> allTeachers,  OperationStatus statusAllTeacher,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeacherState() when $default != null:
return $default(_that.allTeachers,_that.statusAllTeacher,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Teacher> allTeachers,  OperationStatus statusAllTeacher,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _TeacherState():
return $default(_that.allTeachers,_that.statusAllTeacher,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Teacher> allTeachers,  OperationStatus statusAllTeacher,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _TeacherState() when $default != null:
return $default(_that.allTeachers,_that.statusAllTeacher,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeacherState implements TeacherState {
  const _TeacherState({final  List<Teacher> allTeachers = const [], this.statusAllTeacher = OperationStatus.initial, this.errorMessage}): _allTeachers = allTeachers;
  factory _TeacherState.fromJson(Map<String, dynamic> json) => _$TeacherStateFromJson(json);

 final  List<Teacher> _allTeachers;
@override@JsonKey() List<Teacher> get allTeachers {
  if (_allTeachers is EqualUnmodifiableListView) return _allTeachers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allTeachers);
}

@override@JsonKey() final  OperationStatus statusAllTeacher;
@override final  String? errorMessage;

/// Create a copy of TeacherState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeacherStateCopyWith<_TeacherState> get copyWith => __$TeacherStateCopyWithImpl<_TeacherState>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeacherStateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeacherState&&const DeepCollectionEquality().equals(other._allTeachers, _allTeachers)&&(identical(other.statusAllTeacher, statusAllTeacher) || other.statusAllTeacher == statusAllTeacher)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_allTeachers),statusAllTeacher,errorMessage);

@override
String toString() {
  return 'TeacherState(allTeachers: $allTeachers, statusAllTeacher: $statusAllTeacher, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$TeacherStateCopyWith<$Res> implements $TeacherStateCopyWith<$Res> {
  factory _$TeacherStateCopyWith(_TeacherState value, $Res Function(_TeacherState) _then) = __$TeacherStateCopyWithImpl;
@override @useResult
$Res call({
 List<Teacher> allTeachers, OperationStatus statusAllTeacher, String? errorMessage
});




}
/// @nodoc
class __$TeacherStateCopyWithImpl<$Res>
    implements _$TeacherStateCopyWith<$Res> {
  __$TeacherStateCopyWithImpl(this._self, this._then);

  final _TeacherState _self;
  final $Res Function(_TeacherState) _then;

/// Create a copy of TeacherState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allTeachers = null,Object? statusAllTeacher = null,Object? errorMessage = freezed,}) {
  return _then(_TeacherState(
allTeachers: null == allTeachers ? _self._allTeachers : allTeachers // ignore: cast_nullable_to_non_nullable
as List<Teacher>,statusAllTeacher: null == statusAllTeacher ? _self.statusAllTeacher : statusAllTeacher // ignore: cast_nullable_to_non_nullable
as OperationStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
