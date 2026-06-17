// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_reader_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LessonReaderState {

 ReaderStatus get status; Lesson? get lesson; Map<String, dynamic> get answers; int get currentQuestionIndex; int get totalQuestions; bool get isCompleted; String? get error;
/// Create a copy of LessonReaderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonReaderStateCopyWith<LessonReaderState> get copyWith => _$LessonReaderStateCopyWithImpl<LessonReaderState>(this as LessonReaderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonReaderState&&(identical(other.status, status) || other.status == status)&&(identical(other.lesson, lesson) || other.lesson == lesson)&&const DeepCollectionEquality().equals(other.answers, answers)&&(identical(other.currentQuestionIndex, currentQuestionIndex) || other.currentQuestionIndex == currentQuestionIndex)&&(identical(other.totalQuestions, totalQuestions) || other.totalQuestions == totalQuestions)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,status,lesson,const DeepCollectionEquality().hash(answers),currentQuestionIndex,totalQuestions,isCompleted,error);

@override
String toString() {
  return 'LessonReaderState(status: $status, lesson: $lesson, answers: $answers, currentQuestionIndex: $currentQuestionIndex, totalQuestions: $totalQuestions, isCompleted: $isCompleted, error: $error)';
}


}

/// @nodoc
abstract mixin class $LessonReaderStateCopyWith<$Res>  {
  factory $LessonReaderStateCopyWith(LessonReaderState value, $Res Function(LessonReaderState) _then) = _$LessonReaderStateCopyWithImpl;
@useResult
$Res call({
 ReaderStatus status, Lesson? lesson, Map<String, dynamic> answers, int currentQuestionIndex, int totalQuestions, bool isCompleted, String? error
});


$LessonCopyWith<$Res>? get lesson;

}
/// @nodoc
class _$LessonReaderStateCopyWithImpl<$Res>
    implements $LessonReaderStateCopyWith<$Res> {
  _$LessonReaderStateCopyWithImpl(this._self, this._then);

  final LessonReaderState _self;
  final $Res Function(LessonReaderState) _then;

/// Create a copy of LessonReaderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? lesson = freezed,Object? answers = null,Object? currentQuestionIndex = null,Object? totalQuestions = null,Object? isCompleted = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReaderStatus,lesson: freezed == lesson ? _self.lesson : lesson // ignore: cast_nullable_to_non_nullable
as Lesson?,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,currentQuestionIndex: null == currentQuestionIndex ? _self.currentQuestionIndex : currentQuestionIndex // ignore: cast_nullable_to_non_nullable
as int,totalQuestions: null == totalQuestions ? _self.totalQuestions : totalQuestions // ignore: cast_nullable_to_non_nullable
as int,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of LessonReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LessonCopyWith<$Res>? get lesson {
    if (_self.lesson == null) {
    return null;
  }

  return $LessonCopyWith<$Res>(_self.lesson!, (value) {
    return _then(_self.copyWith(lesson: value));
  });
}
}


/// Adds pattern-matching-related methods to [LessonReaderState].
extension LessonReaderStatePatterns on LessonReaderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonReaderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonReaderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonReaderState value)  $default,){
final _that = this;
switch (_that) {
case _LessonReaderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonReaderState value)?  $default,){
final _that = this;
switch (_that) {
case _LessonReaderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReaderStatus status,  Lesson? lesson,  Map<String, dynamic> answers,  int currentQuestionIndex,  int totalQuestions,  bool isCompleted,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonReaderState() when $default != null:
return $default(_that.status,_that.lesson,_that.answers,_that.currentQuestionIndex,_that.totalQuestions,_that.isCompleted,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReaderStatus status,  Lesson? lesson,  Map<String, dynamic> answers,  int currentQuestionIndex,  int totalQuestions,  bool isCompleted,  String? error)  $default,) {final _that = this;
switch (_that) {
case _LessonReaderState():
return $default(_that.status,_that.lesson,_that.answers,_that.currentQuestionIndex,_that.totalQuestions,_that.isCompleted,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReaderStatus status,  Lesson? lesson,  Map<String, dynamic> answers,  int currentQuestionIndex,  int totalQuestions,  bool isCompleted,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _LessonReaderState() when $default != null:
return $default(_that.status,_that.lesson,_that.answers,_that.currentQuestionIndex,_that.totalQuestions,_that.isCompleted,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _LessonReaderState implements LessonReaderState {
  const _LessonReaderState({this.status = ReaderStatus.loading, this.lesson, final  Map<String, dynamic> answers = const {}, this.currentQuestionIndex = 0, this.totalQuestions = 0, this.isCompleted = false, this.error}): _answers = answers;
  

@override@JsonKey() final  ReaderStatus status;
@override final  Lesson? lesson;
 final  Map<String, dynamic> _answers;
@override@JsonKey() Map<String, dynamic> get answers {
  if (_answers is EqualUnmodifiableMapView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_answers);
}

@override@JsonKey() final  int currentQuestionIndex;
@override@JsonKey() final  int totalQuestions;
@override@JsonKey() final  bool isCompleted;
@override final  String? error;

/// Create a copy of LessonReaderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonReaderStateCopyWith<_LessonReaderState> get copyWith => __$LessonReaderStateCopyWithImpl<_LessonReaderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonReaderState&&(identical(other.status, status) || other.status == status)&&(identical(other.lesson, lesson) || other.lesson == lesson)&&const DeepCollectionEquality().equals(other._answers, _answers)&&(identical(other.currentQuestionIndex, currentQuestionIndex) || other.currentQuestionIndex == currentQuestionIndex)&&(identical(other.totalQuestions, totalQuestions) || other.totalQuestions == totalQuestions)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,status,lesson,const DeepCollectionEquality().hash(_answers),currentQuestionIndex,totalQuestions,isCompleted,error);

@override
String toString() {
  return 'LessonReaderState(status: $status, lesson: $lesson, answers: $answers, currentQuestionIndex: $currentQuestionIndex, totalQuestions: $totalQuestions, isCompleted: $isCompleted, error: $error)';
}


}

/// @nodoc
abstract mixin class _$LessonReaderStateCopyWith<$Res> implements $LessonReaderStateCopyWith<$Res> {
  factory _$LessonReaderStateCopyWith(_LessonReaderState value, $Res Function(_LessonReaderState) _then) = __$LessonReaderStateCopyWithImpl;
@override @useResult
$Res call({
 ReaderStatus status, Lesson? lesson, Map<String, dynamic> answers, int currentQuestionIndex, int totalQuestions, bool isCompleted, String? error
});


@override $LessonCopyWith<$Res>? get lesson;

}
/// @nodoc
class __$LessonReaderStateCopyWithImpl<$Res>
    implements _$LessonReaderStateCopyWith<$Res> {
  __$LessonReaderStateCopyWithImpl(this._self, this._then);

  final _LessonReaderState _self;
  final $Res Function(_LessonReaderState) _then;

/// Create a copy of LessonReaderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? lesson = freezed,Object? answers = null,Object? currentQuestionIndex = null,Object? totalQuestions = null,Object? isCompleted = null,Object? error = freezed,}) {
  return _then(_LessonReaderState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReaderStatus,lesson: freezed == lesson ? _self.lesson : lesson // ignore: cast_nullable_to_non_nullable
as Lesson?,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,currentQuestionIndex: null == currentQuestionIndex ? _self.currentQuestionIndex : currentQuestionIndex // ignore: cast_nullable_to_non_nullable
as int,totalQuestions: null == totalQuestions ? _self.totalQuestions : totalQuestions // ignore: cast_nullable_to_non_nullable
as int,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of LessonReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LessonCopyWith<$Res>? get lesson {
    if (_self.lesson == null) {
    return null;
  }

  return $LessonCopyWith<$Res>(_self.lesson!, (value) {
    return _then(_self.copyWith(lesson: value));
  });
}
}

// dart format on
