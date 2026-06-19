// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_reader_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoteReaderState {

 ReaderStatus get status; Note? get note; Map<String, dynamic> get answers; int get currentQuestionIndex; int get totalQuestions; bool get isCompleted; String? get error;
/// Create a copy of NoteReaderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteReaderStateCopyWith<NoteReaderState> get copyWith => _$NoteReaderStateCopyWithImpl<NoteReaderState>(this as NoteReaderState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteReaderState&&(identical(other.status, status) || other.status == status)&&(identical(other.note, note) || other.note == note)&&const DeepCollectionEquality().equals(other.answers, answers)&&(identical(other.currentQuestionIndex, currentQuestionIndex) || other.currentQuestionIndex == currentQuestionIndex)&&(identical(other.totalQuestions, totalQuestions) || other.totalQuestions == totalQuestions)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,status,note,const DeepCollectionEquality().hash(answers),currentQuestionIndex,totalQuestions,isCompleted,error);

@override
String toString() {
  return 'NoteReaderState(status: $status, note: $note, answers: $answers, currentQuestionIndex: $currentQuestionIndex, totalQuestions: $totalQuestions, isCompleted: $isCompleted, error: $error)';
}


}

/// @nodoc
abstract mixin class $NoteReaderStateCopyWith<$Res>  {
  factory $NoteReaderStateCopyWith(NoteReaderState value, $Res Function(NoteReaderState) _then) = _$NoteReaderStateCopyWithImpl;
@useResult
$Res call({
 ReaderStatus status, Note? note, Map<String, dynamic> answers, int currentQuestionIndex, int totalQuestions, bool isCompleted, String? error
});


$NoteCopyWith<$Res>? get note;

}
/// @nodoc
class _$NoteReaderStateCopyWithImpl<$Res>
    implements $NoteReaderStateCopyWith<$Res> {
  _$NoteReaderStateCopyWithImpl(this._self, this._then);

  final NoteReaderState _self;
  final $Res Function(NoteReaderState) _then;

/// Create a copy of NoteReaderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? note = freezed,Object? answers = null,Object? currentQuestionIndex = null,Object? totalQuestions = null,Object? isCompleted = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReaderStatus,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as Note?,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,currentQuestionIndex: null == currentQuestionIndex ? _self.currentQuestionIndex : currentQuestionIndex // ignore: cast_nullable_to_non_nullable
as int,totalQuestions: null == totalQuestions ? _self.totalQuestions : totalQuestions // ignore: cast_nullable_to_non_nullable
as int,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of NoteReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoteCopyWith<$Res>? get note {
    if (_self.note == null) {
    return null;
  }

  return $NoteCopyWith<$Res>(_self.note!, (value) {
    return _then(_self.copyWith(note: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoteReaderState].
extension NoteReaderStatePatterns on NoteReaderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteReaderState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteReaderState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteReaderState value)  $default,){
final _that = this;
switch (_that) {
case _NoteReaderState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteReaderState value)?  $default,){
final _that = this;
switch (_that) {
case _NoteReaderState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReaderStatus status,  Note? note,  Map<String, dynamic> answers,  int currentQuestionIndex,  int totalQuestions,  bool isCompleted,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteReaderState() when $default != null:
return $default(_that.status,_that.note,_that.answers,_that.currentQuestionIndex,_that.totalQuestions,_that.isCompleted,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReaderStatus status,  Note? note,  Map<String, dynamic> answers,  int currentQuestionIndex,  int totalQuestions,  bool isCompleted,  String? error)  $default,) {final _that = this;
switch (_that) {
case _NoteReaderState():
return $default(_that.status,_that.note,_that.answers,_that.currentQuestionIndex,_that.totalQuestions,_that.isCompleted,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReaderStatus status,  Note? note,  Map<String, dynamic> answers,  int currentQuestionIndex,  int totalQuestions,  bool isCompleted,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _NoteReaderState() when $default != null:
return $default(_that.status,_that.note,_that.answers,_that.currentQuestionIndex,_that.totalQuestions,_that.isCompleted,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _NoteReaderState implements NoteReaderState {
  const _NoteReaderState({this.status = ReaderStatus.loading, this.note, final  Map<String, dynamic> answers = const {}, this.currentQuestionIndex = 0, this.totalQuestions = 0, this.isCompleted = false, this.error}): _answers = answers;
  

@override@JsonKey() final  ReaderStatus status;
@override final  Note? note;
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

/// Create a copy of NoteReaderState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteReaderStateCopyWith<_NoteReaderState> get copyWith => __$NoteReaderStateCopyWithImpl<_NoteReaderState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteReaderState&&(identical(other.status, status) || other.status == status)&&(identical(other.note, note) || other.note == note)&&const DeepCollectionEquality().equals(other._answers, _answers)&&(identical(other.currentQuestionIndex, currentQuestionIndex) || other.currentQuestionIndex == currentQuestionIndex)&&(identical(other.totalQuestions, totalQuestions) || other.totalQuestions == totalQuestions)&&(identical(other.isCompleted, isCompleted) || other.isCompleted == isCompleted)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,status,note,const DeepCollectionEquality().hash(_answers),currentQuestionIndex,totalQuestions,isCompleted,error);

@override
String toString() {
  return 'NoteReaderState(status: $status, note: $note, answers: $answers, currentQuestionIndex: $currentQuestionIndex, totalQuestions: $totalQuestions, isCompleted: $isCompleted, error: $error)';
}


}

/// @nodoc
abstract mixin class _$NoteReaderStateCopyWith<$Res> implements $NoteReaderStateCopyWith<$Res> {
  factory _$NoteReaderStateCopyWith(_NoteReaderState value, $Res Function(_NoteReaderState) _then) = __$NoteReaderStateCopyWithImpl;
@override @useResult
$Res call({
 ReaderStatus status, Note? note, Map<String, dynamic> answers, int currentQuestionIndex, int totalQuestions, bool isCompleted, String? error
});


@override $NoteCopyWith<$Res>? get note;

}
/// @nodoc
class __$NoteReaderStateCopyWithImpl<$Res>
    implements _$NoteReaderStateCopyWith<$Res> {
  __$NoteReaderStateCopyWithImpl(this._self, this._then);

  final _NoteReaderState _self;
  final $Res Function(_NoteReaderState) _then;

/// Create a copy of NoteReaderState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? note = freezed,Object? answers = null,Object? currentQuestionIndex = null,Object? totalQuestions = null,Object? isCompleted = null,Object? error = freezed,}) {
  return _then(_NoteReaderState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReaderStatus,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as Note?,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,currentQuestionIndex: null == currentQuestionIndex ? _self.currentQuestionIndex : currentQuestionIndex // ignore: cast_nullable_to_non_nullable
as int,totalQuestions: null == totalQuestions ? _self.totalQuestions : totalQuestions // ignore: cast_nullable_to_non_nullable
as int,isCompleted: null == isCompleted ? _self.isCompleted : isCompleted // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of NoteReaderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoteCopyWith<$Res>? get note {
    if (_self.note == null) {
    return null;
  }

  return $NoteCopyWith<$Res>(_self.note!, (value) {
    return _then(_self.copyWith(note: value));
  });
}
}

// dart format on
