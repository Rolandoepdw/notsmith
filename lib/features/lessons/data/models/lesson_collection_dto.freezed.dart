// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson_collection_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LessonCollectionDto {

 String get lessonId; String get collectionId;
/// Create a copy of LessonCollectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonCollectionDtoCopyWith<LessonCollectionDto> get copyWith => _$LessonCollectionDtoCopyWithImpl<LessonCollectionDto>(this as LessonCollectionDto, _$identity);

  /// Serializes this LessonCollectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LessonCollectionDto&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.collectionId, collectionId) || other.collectionId == collectionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lessonId,collectionId);

@override
String toString() {
  return 'LessonCollectionDto(lessonId: $lessonId, collectionId: $collectionId)';
}


}

/// @nodoc
abstract mixin class $LessonCollectionDtoCopyWith<$Res>  {
  factory $LessonCollectionDtoCopyWith(LessonCollectionDto value, $Res Function(LessonCollectionDto) _then) = _$LessonCollectionDtoCopyWithImpl;
@useResult
$Res call({
 String lessonId, String collectionId
});




}
/// @nodoc
class _$LessonCollectionDtoCopyWithImpl<$Res>
    implements $LessonCollectionDtoCopyWith<$Res> {
  _$LessonCollectionDtoCopyWithImpl(this._self, this._then);

  final LessonCollectionDto _self;
  final $Res Function(LessonCollectionDto) _then;

/// Create a copy of LessonCollectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lessonId = null,Object? collectionId = null,}) {
  return _then(_self.copyWith(
lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,collectionId: null == collectionId ? _self.collectionId : collectionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LessonCollectionDto].
extension LessonCollectionDtoPatterns on LessonCollectionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LessonCollectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LessonCollectionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LessonCollectionDto value)  $default,){
final _that = this;
switch (_that) {
case _LessonCollectionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LessonCollectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _LessonCollectionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lessonId,  String collectionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LessonCollectionDto() when $default != null:
return $default(_that.lessonId,_that.collectionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lessonId,  String collectionId)  $default,) {final _that = this;
switch (_that) {
case _LessonCollectionDto():
return $default(_that.lessonId,_that.collectionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lessonId,  String collectionId)?  $default,) {final _that = this;
switch (_that) {
case _LessonCollectionDto() when $default != null:
return $default(_that.lessonId,_that.collectionId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LessonCollectionDto implements LessonCollectionDto {
  const _LessonCollectionDto({required this.lessonId, required this.collectionId});
  factory _LessonCollectionDto.fromJson(Map<String, dynamic> json) => _$LessonCollectionDtoFromJson(json);

@override final  String lessonId;
@override final  String collectionId;

/// Create a copy of LessonCollectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonCollectionDtoCopyWith<_LessonCollectionDto> get copyWith => __$LessonCollectionDtoCopyWithImpl<_LessonCollectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LessonCollectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LessonCollectionDto&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.collectionId, collectionId) || other.collectionId == collectionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lessonId,collectionId);

@override
String toString() {
  return 'LessonCollectionDto(lessonId: $lessonId, collectionId: $collectionId)';
}


}

/// @nodoc
abstract mixin class _$LessonCollectionDtoCopyWith<$Res> implements $LessonCollectionDtoCopyWith<$Res> {
  factory _$LessonCollectionDtoCopyWith(_LessonCollectionDto value, $Res Function(_LessonCollectionDto) _then) = __$LessonCollectionDtoCopyWithImpl;
@override @useResult
$Res call({
 String lessonId, String collectionId
});




}
/// @nodoc
class __$LessonCollectionDtoCopyWithImpl<$Res>
    implements _$LessonCollectionDtoCopyWith<$Res> {
  __$LessonCollectionDtoCopyWithImpl(this._self, this._then);

  final _LessonCollectionDto _self;
  final $Res Function(_LessonCollectionDto) _then;

/// Create a copy of LessonCollectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lessonId = null,Object? collectionId = null,}) {
  return _then(_LessonCollectionDto(
lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,collectionId: null == collectionId ? _self.collectionId : collectionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
