// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progress_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProgressDto {

 String get noteId; int get questionsAnswered; int get totalQuestions; bool get completed; int? get lastOpenedAt; int get readingTimeSeconds; int get readingPosition;
/// Create a copy of ProgressDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressDtoCopyWith<ProgressDto> get copyWith => _$ProgressDtoCopyWithImpl<ProgressDto>(this as ProgressDto, _$identity);

  /// Serializes this ProgressDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressDto&&(identical(other.noteId, noteId) || other.noteId == noteId)&&(identical(other.questionsAnswered, questionsAnswered) || other.questionsAnswered == questionsAnswered)&&(identical(other.totalQuestions, totalQuestions) || other.totalQuestions == totalQuestions)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.lastOpenedAt, lastOpenedAt) || other.lastOpenedAt == lastOpenedAt)&&(identical(other.readingTimeSeconds, readingTimeSeconds) || other.readingTimeSeconds == readingTimeSeconds)&&(identical(other.readingPosition, readingPosition) || other.readingPosition == readingPosition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noteId,questionsAnswered,totalQuestions,completed,lastOpenedAt,readingTimeSeconds,readingPosition);

@override
String toString() {
  return 'ProgressDto(noteId: $noteId, questionsAnswered: $questionsAnswered, totalQuestions: $totalQuestions, completed: $completed, lastOpenedAt: $lastOpenedAt, readingTimeSeconds: $readingTimeSeconds, readingPosition: $readingPosition)';
}


}

/// @nodoc
abstract mixin class $ProgressDtoCopyWith<$Res>  {
  factory $ProgressDtoCopyWith(ProgressDto value, $Res Function(ProgressDto) _then) = _$ProgressDtoCopyWithImpl;
@useResult
$Res call({
 String noteId, int questionsAnswered, int totalQuestions, bool completed, int? lastOpenedAt, int readingTimeSeconds, int readingPosition
});




}
/// @nodoc
class _$ProgressDtoCopyWithImpl<$Res>
    implements $ProgressDtoCopyWith<$Res> {
  _$ProgressDtoCopyWithImpl(this._self, this._then);

  final ProgressDto _self;
  final $Res Function(ProgressDto) _then;

/// Create a copy of ProgressDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? noteId = null,Object? questionsAnswered = null,Object? totalQuestions = null,Object? completed = null,Object? lastOpenedAt = freezed,Object? readingTimeSeconds = null,Object? readingPosition = null,}) {
  return _then(_self.copyWith(
noteId: null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String,questionsAnswered: null == questionsAnswered ? _self.questionsAnswered : questionsAnswered // ignore: cast_nullable_to_non_nullable
as int,totalQuestions: null == totalQuestions ? _self.totalQuestions : totalQuestions // ignore: cast_nullable_to_non_nullable
as int,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,lastOpenedAt: freezed == lastOpenedAt ? _self.lastOpenedAt : lastOpenedAt // ignore: cast_nullable_to_non_nullable
as int?,readingTimeSeconds: null == readingTimeSeconds ? _self.readingTimeSeconds : readingTimeSeconds // ignore: cast_nullable_to_non_nullable
as int,readingPosition: null == readingPosition ? _self.readingPosition : readingPosition // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgressDto].
extension ProgressDtoPatterns on ProgressDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgressDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgressDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgressDto value)  $default,){
final _that = this;
switch (_that) {
case _ProgressDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgressDto value)?  $default,){
final _that = this;
switch (_that) {
case _ProgressDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String noteId,  int questionsAnswered,  int totalQuestions,  bool completed,  int? lastOpenedAt,  int readingTimeSeconds,  int readingPosition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgressDto() when $default != null:
return $default(_that.noteId,_that.questionsAnswered,_that.totalQuestions,_that.completed,_that.lastOpenedAt,_that.readingTimeSeconds,_that.readingPosition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String noteId,  int questionsAnswered,  int totalQuestions,  bool completed,  int? lastOpenedAt,  int readingTimeSeconds,  int readingPosition)  $default,) {final _that = this;
switch (_that) {
case _ProgressDto():
return $default(_that.noteId,_that.questionsAnswered,_that.totalQuestions,_that.completed,_that.lastOpenedAt,_that.readingTimeSeconds,_that.readingPosition);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String noteId,  int questionsAnswered,  int totalQuestions,  bool completed,  int? lastOpenedAt,  int readingTimeSeconds,  int readingPosition)?  $default,) {final _that = this;
switch (_that) {
case _ProgressDto() when $default != null:
return $default(_that.noteId,_that.questionsAnswered,_that.totalQuestions,_that.completed,_that.lastOpenedAt,_that.readingTimeSeconds,_that.readingPosition);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProgressDto implements ProgressDto {
  const _ProgressDto({required this.noteId, this.questionsAnswered = 0, this.totalQuestions = 0, this.completed = false, this.lastOpenedAt, this.readingTimeSeconds = 0, this.readingPosition = 0});
  factory _ProgressDto.fromJson(Map<String, dynamic> json) => _$ProgressDtoFromJson(json);

@override final  String noteId;
@override@JsonKey() final  int questionsAnswered;
@override@JsonKey() final  int totalQuestions;
@override@JsonKey() final  bool completed;
@override final  int? lastOpenedAt;
@override@JsonKey() final  int readingTimeSeconds;
@override@JsonKey() final  int readingPosition;

/// Create a copy of ProgressDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressDtoCopyWith<_ProgressDto> get copyWith => __$ProgressDtoCopyWithImpl<_ProgressDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProgressDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressDto&&(identical(other.noteId, noteId) || other.noteId == noteId)&&(identical(other.questionsAnswered, questionsAnswered) || other.questionsAnswered == questionsAnswered)&&(identical(other.totalQuestions, totalQuestions) || other.totalQuestions == totalQuestions)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.lastOpenedAt, lastOpenedAt) || other.lastOpenedAt == lastOpenedAt)&&(identical(other.readingTimeSeconds, readingTimeSeconds) || other.readingTimeSeconds == readingTimeSeconds)&&(identical(other.readingPosition, readingPosition) || other.readingPosition == readingPosition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noteId,questionsAnswered,totalQuestions,completed,lastOpenedAt,readingTimeSeconds,readingPosition);

@override
String toString() {
  return 'ProgressDto(noteId: $noteId, questionsAnswered: $questionsAnswered, totalQuestions: $totalQuestions, completed: $completed, lastOpenedAt: $lastOpenedAt, readingTimeSeconds: $readingTimeSeconds, readingPosition: $readingPosition)';
}


}

/// @nodoc
abstract mixin class _$ProgressDtoCopyWith<$Res> implements $ProgressDtoCopyWith<$Res> {
  factory _$ProgressDtoCopyWith(_ProgressDto value, $Res Function(_ProgressDto) _then) = __$ProgressDtoCopyWithImpl;
@override @useResult
$Res call({
 String noteId, int questionsAnswered, int totalQuestions, bool completed, int? lastOpenedAt, int readingTimeSeconds, int readingPosition
});




}
/// @nodoc
class __$ProgressDtoCopyWithImpl<$Res>
    implements _$ProgressDtoCopyWith<$Res> {
  __$ProgressDtoCopyWithImpl(this._self, this._then);

  final _ProgressDto _self;
  final $Res Function(_ProgressDto) _then;

/// Create a copy of ProgressDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noteId = null,Object? questionsAnswered = null,Object? totalQuestions = null,Object? completed = null,Object? lastOpenedAt = freezed,Object? readingTimeSeconds = null,Object? readingPosition = null,}) {
  return _then(_ProgressDto(
noteId: null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String,questionsAnswered: null == questionsAnswered ? _self.questionsAnswered : questionsAnswered // ignore: cast_nullable_to_non_nullable
as int,totalQuestions: null == totalQuestions ? _self.totalQuestions : totalQuestions // ignore: cast_nullable_to_non_nullable
as int,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,lastOpenedAt: freezed == lastOpenedAt ? _self.lastOpenedAt : lastOpenedAt // ignore: cast_nullable_to_non_nullable
as int?,readingTimeSeconds: null == readingTimeSeconds ? _self.readingTimeSeconds : readingTimeSeconds // ignore: cast_nullable_to_non_nullable
as int,readingPosition: null == readingPosition ? _self.readingPosition : readingPosition // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
