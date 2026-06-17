// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mermaid_chart_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MermaidChartDto {

 String get id; String get lessonId; String get definition;
/// Create a copy of MermaidChartDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MermaidChartDtoCopyWith<MermaidChartDto> get copyWith => _$MermaidChartDtoCopyWithImpl<MermaidChartDto>(this as MermaidChartDto, _$identity);

  /// Serializes this MermaidChartDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MermaidChartDto&&(identical(other.id, id) || other.id == id)&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.definition, definition) || other.definition == definition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,lessonId,definition);

@override
String toString() {
  return 'MermaidChartDto(id: $id, lessonId: $lessonId, definition: $definition)';
}


}

/// @nodoc
abstract mixin class $MermaidChartDtoCopyWith<$Res>  {
  factory $MermaidChartDtoCopyWith(MermaidChartDto value, $Res Function(MermaidChartDto) _then) = _$MermaidChartDtoCopyWithImpl;
@useResult
$Res call({
 String id, String lessonId, String definition
});




}
/// @nodoc
class _$MermaidChartDtoCopyWithImpl<$Res>
    implements $MermaidChartDtoCopyWith<$Res> {
  _$MermaidChartDtoCopyWithImpl(this._self, this._then);

  final MermaidChartDto _self;
  final $Res Function(MermaidChartDto) _then;

/// Create a copy of MermaidChartDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? lessonId = null,Object? definition = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,definition: null == definition ? _self.definition : definition // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MermaidChartDto].
extension MermaidChartDtoPatterns on MermaidChartDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MermaidChartDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MermaidChartDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MermaidChartDto value)  $default,){
final _that = this;
switch (_that) {
case _MermaidChartDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MermaidChartDto value)?  $default,){
final _that = this;
switch (_that) {
case _MermaidChartDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String lessonId,  String definition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MermaidChartDto() when $default != null:
return $default(_that.id,_that.lessonId,_that.definition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String lessonId,  String definition)  $default,) {final _that = this;
switch (_that) {
case _MermaidChartDto():
return $default(_that.id,_that.lessonId,_that.definition);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String lessonId,  String definition)?  $default,) {final _that = this;
switch (_that) {
case _MermaidChartDto() when $default != null:
return $default(_that.id,_that.lessonId,_that.definition);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MermaidChartDto implements MermaidChartDto {
  const _MermaidChartDto({required this.id, required this.lessonId, required this.definition});
  factory _MermaidChartDto.fromJson(Map<String, dynamic> json) => _$MermaidChartDtoFromJson(json);

@override final  String id;
@override final  String lessonId;
@override final  String definition;

/// Create a copy of MermaidChartDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MermaidChartDtoCopyWith<_MermaidChartDto> get copyWith => __$MermaidChartDtoCopyWithImpl<_MermaidChartDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MermaidChartDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MermaidChartDto&&(identical(other.id, id) || other.id == id)&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.definition, definition) || other.definition == definition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,lessonId,definition);

@override
String toString() {
  return 'MermaidChartDto(id: $id, lessonId: $lessonId, definition: $definition)';
}


}

/// @nodoc
abstract mixin class _$MermaidChartDtoCopyWith<$Res> implements $MermaidChartDtoCopyWith<$Res> {
  factory _$MermaidChartDtoCopyWith(_MermaidChartDto value, $Res Function(_MermaidChartDto) _then) = __$MermaidChartDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String lessonId, String definition
});




}
/// @nodoc
class __$MermaidChartDtoCopyWithImpl<$Res>
    implements _$MermaidChartDtoCopyWith<$Res> {
  __$MermaidChartDtoCopyWithImpl(this._self, this._then);

  final _MermaidChartDto _self;
  final $Res Function(_MermaidChartDto) _then;

/// Create a copy of MermaidChartDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? lessonId = null,Object? definition = null,}) {
  return _then(_MermaidChartDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,lessonId: null == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String,definition: null == definition ? _self.definition : definition // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
