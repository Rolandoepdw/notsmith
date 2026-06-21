// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoteDto {

 String get id; String get title; String get contentMd; String? get coverImageSrc; String? get assetsJson; String? get questionsJson; String? get mermaidChartsJson; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of NoteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteDtoCopyWith<NoteDto> get copyWith => _$NoteDtoCopyWithImpl<NoteDto>(this as NoteDto, _$identity);

  /// Serializes this NoteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.contentMd, contentMd) || other.contentMd == contentMd)&&(identical(other.coverImageSrc, coverImageSrc) || other.coverImageSrc == coverImageSrc)&&(identical(other.assetsJson, assetsJson) || other.assetsJson == assetsJson)&&(identical(other.questionsJson, questionsJson) || other.questionsJson == questionsJson)&&(identical(other.mermaidChartsJson, mermaidChartsJson) || other.mermaidChartsJson == mermaidChartsJson)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,contentMd,coverImageSrc,assetsJson,questionsJson,mermaidChartsJson,createdAt,updatedAt);

@override
String toString() {
  return 'NoteDto(id: $id, title: $title, contentMd: $contentMd, coverImageSrc: $coverImageSrc, assetsJson: $assetsJson, questionsJson: $questionsJson, mermaidChartsJson: $mermaidChartsJson, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $NoteDtoCopyWith<$Res>  {
  factory $NoteDtoCopyWith(NoteDto value, $Res Function(NoteDto) _then) = _$NoteDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String contentMd, String? coverImageSrc, String? assetsJson, String? questionsJson, String? mermaidChartsJson, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$NoteDtoCopyWithImpl<$Res>
    implements $NoteDtoCopyWith<$Res> {
  _$NoteDtoCopyWithImpl(this._self, this._then);

  final NoteDto _self;
  final $Res Function(NoteDto) _then;

/// Create a copy of NoteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? contentMd = null,Object? coverImageSrc = freezed,Object? assetsJson = freezed,Object? questionsJson = freezed,Object? mermaidChartsJson = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,contentMd: null == contentMd ? _self.contentMd : contentMd // ignore: cast_nullable_to_non_nullable
as String,coverImageSrc: freezed == coverImageSrc ? _self.coverImageSrc : coverImageSrc // ignore: cast_nullable_to_non_nullable
as String?,assetsJson: freezed == assetsJson ? _self.assetsJson : assetsJson // ignore: cast_nullable_to_non_nullable
as String?,questionsJson: freezed == questionsJson ? _self.questionsJson : questionsJson // ignore: cast_nullable_to_non_nullable
as String?,mermaidChartsJson: freezed == mermaidChartsJson ? _self.mermaidChartsJson : mermaidChartsJson // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [NoteDto].
extension NoteDtoPatterns on NoteDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteDto value)  $default,){
final _that = this;
switch (_that) {
case _NoteDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteDto value)?  $default,){
final _that = this;
switch (_that) {
case _NoteDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String contentMd,  String? coverImageSrc,  String? assetsJson,  String? questionsJson,  String? mermaidChartsJson,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteDto() when $default != null:
return $default(_that.id,_that.title,_that.contentMd,_that.coverImageSrc,_that.assetsJson,_that.questionsJson,_that.mermaidChartsJson,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String contentMd,  String? coverImageSrc,  String? assetsJson,  String? questionsJson,  String? mermaidChartsJson,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _NoteDto():
return $default(_that.id,_that.title,_that.contentMd,_that.coverImageSrc,_that.assetsJson,_that.questionsJson,_that.mermaidChartsJson,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String contentMd,  String? coverImageSrc,  String? assetsJson,  String? questionsJson,  String? mermaidChartsJson,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _NoteDto() when $default != null:
return $default(_that.id,_that.title,_that.contentMd,_that.coverImageSrc,_that.assetsJson,_that.questionsJson,_that.mermaidChartsJson,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteDto implements NoteDto {
  const _NoteDto({required this.id, required this.title, required this.contentMd, this.coverImageSrc, this.assetsJson, this.questionsJson, this.mermaidChartsJson, required this.createdAt, required this.updatedAt});
  factory _NoteDto.fromJson(Map<String, dynamic> json) => _$NoteDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String contentMd;
@override final  String? coverImageSrc;
@override final  String? assetsJson;
@override final  String? questionsJson;
@override final  String? mermaidChartsJson;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of NoteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteDtoCopyWith<_NoteDto> get copyWith => __$NoteDtoCopyWithImpl<_NoteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.contentMd, contentMd) || other.contentMd == contentMd)&&(identical(other.coverImageSrc, coverImageSrc) || other.coverImageSrc == coverImageSrc)&&(identical(other.assetsJson, assetsJson) || other.assetsJson == assetsJson)&&(identical(other.questionsJson, questionsJson) || other.questionsJson == questionsJson)&&(identical(other.mermaidChartsJson, mermaidChartsJson) || other.mermaidChartsJson == mermaidChartsJson)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,contentMd,coverImageSrc,assetsJson,questionsJson,mermaidChartsJson,createdAt,updatedAt);

@override
String toString() {
  return 'NoteDto(id: $id, title: $title, contentMd: $contentMd, coverImageSrc: $coverImageSrc, assetsJson: $assetsJson, questionsJson: $questionsJson, mermaidChartsJson: $mermaidChartsJson, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$NoteDtoCopyWith<$Res> implements $NoteDtoCopyWith<$Res> {
  factory _$NoteDtoCopyWith(_NoteDto value, $Res Function(_NoteDto) _then) = __$NoteDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String contentMd, String? coverImageSrc, String? assetsJson, String? questionsJson, String? mermaidChartsJson, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$NoteDtoCopyWithImpl<$Res>
    implements _$NoteDtoCopyWith<$Res> {
  __$NoteDtoCopyWithImpl(this._self, this._then);

  final _NoteDto _self;
  final $Res Function(_NoteDto) _then;

/// Create a copy of NoteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? contentMd = null,Object? coverImageSrc = freezed,Object? assetsJson = freezed,Object? questionsJson = freezed,Object? mermaidChartsJson = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_NoteDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,contentMd: null == contentMd ? _self.contentMd : contentMd // ignore: cast_nullable_to_non_nullable
as String,coverImageSrc: freezed == coverImageSrc ? _self.coverImageSrc : coverImageSrc // ignore: cast_nullable_to_non_nullable
as String?,assetsJson: freezed == assetsJson ? _self.assetsJson : assetsJson // ignore: cast_nullable_to_non_nullable
as String?,questionsJson: freezed == questionsJson ? _self.questionsJson : questionsJson // ignore: cast_nullable_to_non_nullable
as String?,mermaidChartsJson: freezed == mermaidChartsJson ? _self.mermaidChartsJson : mermaidChartsJson // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
