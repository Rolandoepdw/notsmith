// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorite_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FavoriteDto {

 String get lessonId; int get createdAt;
/// Create a copy of FavoriteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavoriteDtoCopyWith<FavoriteDto> get copyWith => _$FavoriteDtoCopyWithImpl<FavoriteDto>(this as FavoriteDto, _$identity);

  /// Serializes this FavoriteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavoriteDto&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lessonId,createdAt);

@override
String toString() {
  return 'FavoriteDto(lessonId: $lessonId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $FavoriteDtoCopyWith<$Res>  {
  factory $FavoriteDtoCopyWith(FavoriteDto value, $Res Function(FavoriteDto) _then) = _$FavoriteDtoCopyWithImpl;
@useResult
$Res call({
 String lessonId, int createdAt
});




}
/// @nodoc
class _$FavoriteDtoCopyWithImpl<$Res>
    implements $FavoriteDtoCopyWith<$Res> {
  _$FavoriteDtoCopyWithImpl(this._self, this._then);

  final FavoriteDto _self;
  final $Res Function(FavoriteDto) _then;

/// Create a copy of FavoriteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lessonId = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FavoriteDto].
extension FavoriteDtoPatterns on FavoriteDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavoriteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavoriteDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavoriteDto value)  $default,){
final _that = this;
switch (_that) {
case _FavoriteDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavoriteDto value)?  $default,){
final _that = this;
switch (_that) {
case _FavoriteDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String lessonId,  int createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavoriteDto() when $default != null:
return $default(_that.lessonId,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String lessonId,  int createdAt)  $default,) {final _that = this;
switch (_that) {
case _FavoriteDto():
return $default(_that.lessonId,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String lessonId,  int createdAt)?  $default,) {final _that = this;
switch (_that) {
case _FavoriteDto() when $default != null:
return $default(_that.lessonId,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FavoriteDto implements FavoriteDto {
  const _FavoriteDto({required this.lessonId, required this.createdAt});
  factory _FavoriteDto.fromJson(Map<String, dynamic> json) => _$FavoriteDtoFromJson(json);

@override final  String lessonId;
@override final  int createdAt;

/// Create a copy of FavoriteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoriteDtoCopyWith<_FavoriteDto> get copyWith => __$FavoriteDtoCopyWithImpl<_FavoriteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FavoriteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteDto&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,lessonId,createdAt);

@override
String toString() {
  return 'FavoriteDto(lessonId: $lessonId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$FavoriteDtoCopyWith<$Res> implements $FavoriteDtoCopyWith<$Res> {
  factory _$FavoriteDtoCopyWith(_FavoriteDto value, $Res Function(_FavoriteDto) _then) = __$FavoriteDtoCopyWithImpl;
@override @useResult
$Res call({
 String lessonId, int createdAt
});




}
/// @nodoc
class __$FavoriteDtoCopyWithImpl<$Res>
    implements _$FavoriteDtoCopyWith<$Res> {
  __$FavoriteDtoCopyWithImpl(this._self, this._then);

  final _FavoriteDto _self;
  final $Res Function(_FavoriteDto) _then;

/// Create a copy of FavoriteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lessonId = null,Object? createdAt = null,}) {
  return _then(_FavoriteDto(
lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
