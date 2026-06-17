// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_tag_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LessonTagDto {

 String get lessonId; String get tag; String get source;
/// Create a copy of LessonTagDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonTagDtoCopyWith<LessonTagDto> get copyWith => _$LessonTagDtoCopyWithImpl<LessonTagDto>(this as LessonTagDto, _$identity);

  /// Serializes this LessonTagDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonTagDto&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lessonId,tag,source);

@override
String toString() {
  return 'LessonTagDto(lessonId: $lessonId, tag: $tag, source: $source)';
}


}

/// @nodoc
abstract mixin class $LessonTagDtoCopyWith<$Res>  {
  factory $LessonTagDtoCopyWith(LessonTagDto value, $Res Function(LessonTagDto) _then) = _$LessonTagDtoCopyWithImpl;
@useResult
$Res call({
 String lessonId, String tag, String source
});




}
/// @nodoc
class _$LessonTagDtoCopyWithImpl<$Res>
    implements $LessonTagDtoCopyWith<$Res> {
  _$LessonTagDtoCopyWithImpl(this._self, this._then);

  final LessonTagDto _self;
  final $Res Function(LessonTagDto) _then;

/// Create a copy of LessonTagDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lessonId = null,Object? tag = null,Object? source = null,}) {
  return _then(_self.copyWith(
lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LessonTagDto].
extension LessonTagDtoPatterns on LessonTagDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonTagDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonTagDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonTagDto value)  $default,){
final _that = this;
switch (_that) {
case _LessonTagDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonTagDto value)?  $default,){
final _that = this;
switch (_that) {
case _LessonTagDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lessonId,  String tag,  String source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonTagDto() when $default != null:
return $default(_that.lessonId,_that.tag,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lessonId,  String tag,  String source)  $default,) {final _that = this;
switch (_that) {
case _LessonTagDto():
return $default(_that.lessonId,_that.tag,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lessonId,  String tag,  String source)?  $default,) {final _that = this;
switch (_that) {
case _LessonTagDto() when $default != null:
return $default(_that.lessonId,_that.tag,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LessonTagDto implements LessonTagDto {
  const _LessonTagDto({required this.lessonId, required this.tag, this.source = 'manual'});
  factory _LessonTagDto.fromJson(Map<String, dynamic> json) => _$LessonTagDtoFromJson(json);

@override final  String lessonId;
@override final  String tag;
@override@JsonKey() final  String source;

/// Create a copy of LessonTagDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonTagDtoCopyWith<_LessonTagDto> get copyWith => __$LessonTagDtoCopyWithImpl<_LessonTagDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LessonTagDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonTagDto&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.tag, tag) || other.tag == tag)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lessonId,tag,source);

@override
String toString() {
  return 'LessonTagDto(lessonId: $lessonId, tag: $tag, source: $source)';
}


}

/// @nodoc
abstract mixin class _$LessonTagDtoCopyWith<$Res> implements $LessonTagDtoCopyWith<$Res> {
  factory _$LessonTagDtoCopyWith(_LessonTagDto value, $Res Function(_LessonTagDto) _then) = __$LessonTagDtoCopyWithImpl;
@override @useResult
$Res call({
 String lessonId, String tag, String source
});




}
/// @nodoc
class __$LessonTagDtoCopyWithImpl<$Res>
    implements _$LessonTagDtoCopyWith<$Res> {
  __$LessonTagDtoCopyWithImpl(this._self, this._then);

  final _LessonTagDto _self;
  final $Res Function(_LessonTagDto) _then;

/// Create a copy of LessonTagDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lessonId = null,Object? tag = null,Object? source = null,}) {
  return _then(_LessonTagDto(
lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,tag: null == tag ? _self.tag : tag // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
