// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'asset_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AssetDto {

 String get id; String get lessonId; String get type; String get src; String? get alt; String? get caption;
/// Create a copy of AssetDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssetDtoCopyWith<AssetDto> get copyWith => _$AssetDtoCopyWithImpl<AssetDto>(this as AssetDto, _$identity);

  /// Serializes this AssetDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssetDto&&(identical(other.id, id) || other.id == id)&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.type, type) || other.type == type)&&(identical(other.src, src) || other.src == src)&&(identical(other.alt, alt) || other.alt == alt)&&(identical(other.caption, caption) || other.caption == caption));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,lessonId,type,src,alt,caption);

@override
String toString() {
  return 'AssetDto(id: $id, lessonId: $lessonId, type: $type, src: $src, alt: $alt, caption: $caption)';
}


}

/// @nodoc
abstract mixin class $AssetDtoCopyWith<$Res>  {
  factory $AssetDtoCopyWith(AssetDto value, $Res Function(AssetDto) _then) = _$AssetDtoCopyWithImpl;
@useResult
$Res call({
 String id, String lessonId, String type, String src, String? alt, String? caption
});




}
/// @nodoc
class _$AssetDtoCopyWithImpl<$Res>
    implements $AssetDtoCopyWith<$Res> {
  _$AssetDtoCopyWithImpl(this._self, this._then);

  final AssetDto _self;
  final $Res Function(AssetDto) _then;

/// Create a copy of AssetDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? lessonId = null,Object? type = null,Object? src = null,Object? alt = freezed,Object? caption = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,src: null == src ? _self.src : src // ignore: cast_nullable_to_non_nullable
as String,alt: freezed == alt ? _self.alt : alt // ignore: cast_nullable_to_non_nullable
as String?,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AssetDto].
extension AssetDtoPatterns on AssetDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssetDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssetDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssetDto value)  $default,){
final _that = this;
switch (_that) {
case _AssetDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssetDto value)?  $default,){
final _that = this;
switch (_that) {
case _AssetDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String lessonId,  String type,  String src,  String? alt,  String? caption)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssetDto() when $default != null:
return $default(_that.id,_that.lessonId,_that.type,_that.src,_that.alt,_that.caption);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String lessonId,  String type,  String src,  String? alt,  String? caption)  $default,) {final _that = this;
switch (_that) {
case _AssetDto():
return $default(_that.id,_that.lessonId,_that.type,_that.src,_that.alt,_that.caption);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String lessonId,  String type,  String src,  String? alt,  String? caption)?  $default,) {final _that = this;
switch (_that) {
case _AssetDto() when $default != null:
return $default(_that.id,_that.lessonId,_that.type,_that.src,_that.alt,_that.caption);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AssetDto implements AssetDto {
  const _AssetDto({required this.id, required this.lessonId, required this.type, required this.src, this.alt, this.caption});
  factory _AssetDto.fromJson(Map<String, dynamic> json) => _$AssetDtoFromJson(json);

@override final  String id;
@override final  String lessonId;
@override final  String type;
@override final  String src;
@override final  String? alt;
@override final  String? caption;

/// Create a copy of AssetDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssetDtoCopyWith<_AssetDto> get copyWith => __$AssetDtoCopyWithImpl<_AssetDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AssetDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssetDto&&(identical(other.id, id) || other.id == id)&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.type, type) || other.type == type)&&(identical(other.src, src) || other.src == src)&&(identical(other.alt, alt) || other.alt == alt)&&(identical(other.caption, caption) || other.caption == caption));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,lessonId,type,src,alt,caption);

@override
String toString() {
  return 'AssetDto(id: $id, lessonId: $lessonId, type: $type, src: $src, alt: $alt, caption: $caption)';
}


}

/// @nodoc
abstract mixin class _$AssetDtoCopyWith<$Res> implements $AssetDtoCopyWith<$Res> {
  factory _$AssetDtoCopyWith(_AssetDto value, $Res Function(_AssetDto) _then) = __$AssetDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String lessonId, String type, String src, String? alt, String? caption
});




}
/// @nodoc
class __$AssetDtoCopyWithImpl<$Res>
    implements _$AssetDtoCopyWith<$Res> {
  __$AssetDtoCopyWithImpl(this._self, this._then);

  final _AssetDto _self;
  final $Res Function(_AssetDto) _then;

/// Create a copy of AssetDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? lessonId = null,Object? type = null,Object? src = null,Object? alt = freezed,Object? caption = freezed,}) {
  return _then(_AssetDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,src: null == src ? _self.src : src // ignore: cast_nullable_to_non_nullable
as String,alt: freezed == alt ? _self.alt : alt // ignore: cast_nullable_to_non_nullable
as String?,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
