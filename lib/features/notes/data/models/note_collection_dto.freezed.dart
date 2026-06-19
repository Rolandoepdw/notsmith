// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_collection_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoteCollectionDto {

 String get noteId; String get collectionId;
/// Create a copy of NoteCollectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteCollectionDtoCopyWith<NoteCollectionDto> get copyWith => _$NoteCollectionDtoCopyWithImpl<NoteCollectionDto>(this as NoteCollectionDto, _$identity);

  /// Serializes this NoteCollectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteCollectionDto&&(identical(other.noteId, noteId) || other.noteId == noteId)&&(identical(other.collectionId, collectionId) || other.collectionId == collectionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noteId,collectionId);

@override
String toString() {
  return 'NoteCollectionDto(noteId: $noteId, collectionId: $collectionId)';
}


}

/// @nodoc
abstract mixin class $NoteCollectionDtoCopyWith<$Res>  {
  factory $NoteCollectionDtoCopyWith(NoteCollectionDto value, $Res Function(NoteCollectionDto) _then) = _$NoteCollectionDtoCopyWithImpl;
@useResult
$Res call({
 String noteId, String collectionId
});




}
/// @nodoc
class _$NoteCollectionDtoCopyWithImpl<$Res>
    implements $NoteCollectionDtoCopyWith<$Res> {
  _$NoteCollectionDtoCopyWithImpl(this._self, this._then);

  final NoteCollectionDto _self;
  final $Res Function(NoteCollectionDto) _then;

/// Create a copy of NoteCollectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? noteId = null,Object? collectionId = null,}) {
  return _then(_self.copyWith(
noteId: null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String,collectionId: null == collectionId ? _self.collectionId : collectionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NoteCollectionDto].
extension NoteCollectionDtoPatterns on NoteCollectionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteCollectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteCollectionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteCollectionDto value)  $default,){
final _that = this;
switch (_that) {
case _NoteCollectionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteCollectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _NoteCollectionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String noteId,  String collectionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteCollectionDto() when $default != null:
return $default(_that.noteId,_that.collectionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String noteId,  String collectionId)  $default,) {final _that = this;
switch (_that) {
case _NoteCollectionDto():
return $default(_that.noteId,_that.collectionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String noteId,  String collectionId)?  $default,) {final _that = this;
switch (_that) {
case _NoteCollectionDto() when $default != null:
return $default(_that.noteId,_that.collectionId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteCollectionDto implements NoteCollectionDto {
  const _NoteCollectionDto({required this.noteId, required this.collectionId});
  factory _NoteCollectionDto.fromJson(Map<String, dynamic> json) => _$NoteCollectionDtoFromJson(json);

@override final  String noteId;
@override final  String collectionId;

/// Create a copy of NoteCollectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteCollectionDtoCopyWith<_NoteCollectionDto> get copyWith => __$NoteCollectionDtoCopyWithImpl<_NoteCollectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteCollectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteCollectionDto&&(identical(other.noteId, noteId) || other.noteId == noteId)&&(identical(other.collectionId, collectionId) || other.collectionId == collectionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,noteId,collectionId);

@override
String toString() {
  return 'NoteCollectionDto(noteId: $noteId, collectionId: $collectionId)';
}


}

/// @nodoc
abstract mixin class _$NoteCollectionDtoCopyWith<$Res> implements $NoteCollectionDtoCopyWith<$Res> {
  factory _$NoteCollectionDtoCopyWith(_NoteCollectionDto value, $Res Function(_NoteCollectionDto) _then) = __$NoteCollectionDtoCopyWithImpl;
@override @useResult
$Res call({
 String noteId, String collectionId
});




}
/// @nodoc
class __$NoteCollectionDtoCopyWithImpl<$Res>
    implements _$NoteCollectionDtoCopyWith<$Res> {
  __$NoteCollectionDtoCopyWithImpl(this._self, this._then);

  final _NoteCollectionDto _self;
  final $Res Function(_NoteCollectionDto) _then;

/// Create a copy of NoteCollectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? noteId = null,Object? collectionId = null,}) {
  return _then(_NoteCollectionDto(
noteId: null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String,collectionId: null == collectionId ? _self.collectionId : collectionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
