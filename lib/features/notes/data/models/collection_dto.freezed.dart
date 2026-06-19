// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'collection_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CollectionDto {

 String get id; String get name; String? get icon; String? get color; int get sortOrder; int get createdAt;
/// Create a copy of CollectionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CollectionDtoCopyWith<CollectionDto> get copyWith => _$CollectionDtoCopyWithImpl<CollectionDto>(this as CollectionDto, _$identity);

  /// Serializes this CollectionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CollectionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,icon,color,sortOrder,createdAt);

@override
String toString() {
  return 'CollectionDto(id: $id, name: $name, icon: $icon, color: $color, sortOrder: $sortOrder, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $CollectionDtoCopyWith<$Res>  {
  factory $CollectionDtoCopyWith(CollectionDto value, $Res Function(CollectionDto) _then) = _$CollectionDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? icon, String? color, int sortOrder, int createdAt
});




}
/// @nodoc
class _$CollectionDtoCopyWithImpl<$Res>
    implements $CollectionDtoCopyWith<$Res> {
  _$CollectionDtoCopyWithImpl(this._self, this._then);

  final CollectionDto _self;
  final $Res Function(CollectionDto) _then;

/// Create a copy of CollectionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? icon = freezed,Object? color = freezed,Object? sortOrder = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CollectionDto].
extension CollectionDtoPatterns on CollectionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CollectionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CollectionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CollectionDto value)  $default,){
final _that = this;
switch (_that) {
case _CollectionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CollectionDto value)?  $default,){
final _that = this;
switch (_that) {
case _CollectionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? icon,  String? color,  int sortOrder,  int createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CollectionDto() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.color,_that.sortOrder,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? icon,  String? color,  int sortOrder,  int createdAt)  $default,) {final _that = this;
switch (_that) {
case _CollectionDto():
return $default(_that.id,_that.name,_that.icon,_that.color,_that.sortOrder,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? icon,  String? color,  int sortOrder,  int createdAt)?  $default,) {final _that = this;
switch (_that) {
case _CollectionDto() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.color,_that.sortOrder,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CollectionDto implements CollectionDto {
  const _CollectionDto({required this.id, required this.name, this.icon, this.color, this.sortOrder = 0, required this.createdAt});
  factory _CollectionDto.fromJson(Map<String, dynamic> json) => _$CollectionDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? icon;
@override final  String? color;
@override@JsonKey() final  int sortOrder;
@override final  int createdAt;

/// Create a copy of CollectionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CollectionDtoCopyWith<_CollectionDto> get copyWith => __$CollectionDtoCopyWithImpl<_CollectionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CollectionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CollectionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,icon,color,sortOrder,createdAt);

@override
String toString() {
  return 'CollectionDto(id: $id, name: $name, icon: $icon, color: $color, sortOrder: $sortOrder, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$CollectionDtoCopyWith<$Res> implements $CollectionDtoCopyWith<$Res> {
  factory _$CollectionDtoCopyWith(_CollectionDto value, $Res Function(_CollectionDto) _then) = __$CollectionDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? icon, String? color, int sortOrder, int createdAt
});




}
/// @nodoc
class __$CollectionDtoCopyWithImpl<$Res>
    implements _$CollectionDtoCopyWith<$Res> {
  __$CollectionDtoCopyWithImpl(this._self, this._then);

  final _CollectionDto _self;
  final $Res Function(_CollectionDto) _then;

/// Create a copy of CollectionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? icon = freezed,Object? color = freezed,Object? sortOrder = null,Object? createdAt = null,}) {
  return _then(_CollectionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String?,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
