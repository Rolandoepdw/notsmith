// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'snapshot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EditorSnapshot {

 String get id; String get contentMd; DateTime get timestamp; String get aiPrompt; String get changeDescription;
/// Create a copy of EditorSnapshot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditorSnapshotCopyWith<EditorSnapshot> get copyWith => _$EditorSnapshotCopyWithImpl<EditorSnapshot>(this as EditorSnapshot, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditorSnapshot&&(identical(other.id, id) || other.id == id)&&(identical(other.contentMd, contentMd) || other.contentMd == contentMd)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.aiPrompt, aiPrompt) || other.aiPrompt == aiPrompt)&&(identical(other.changeDescription, changeDescription) || other.changeDescription == changeDescription));
}


@override
int get hashCode => Object.hash(runtimeType,id,contentMd,timestamp,aiPrompt,changeDescription);

@override
String toString() {
  return 'EditorSnapshot(id: $id, contentMd: $contentMd, timestamp: $timestamp, aiPrompt: $aiPrompt, changeDescription: $changeDescription)';
}


}

/// @nodoc
abstract mixin class $EditorSnapshotCopyWith<$Res>  {
  factory $EditorSnapshotCopyWith(EditorSnapshot value, $Res Function(EditorSnapshot) _then) = _$EditorSnapshotCopyWithImpl;
@useResult
$Res call({
 String id, String contentMd, DateTime timestamp, String aiPrompt, String changeDescription
});




}
/// @nodoc
class _$EditorSnapshotCopyWithImpl<$Res>
    implements $EditorSnapshotCopyWith<$Res> {
  _$EditorSnapshotCopyWithImpl(this._self, this._then);

  final EditorSnapshot _self;
  final $Res Function(EditorSnapshot) _then;

/// Create a copy of EditorSnapshot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? contentMd = null,Object? timestamp = null,Object? aiPrompt = null,Object? changeDescription = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,contentMd: null == contentMd ? _self.contentMd : contentMd // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,aiPrompt: null == aiPrompt ? _self.aiPrompt : aiPrompt // ignore: cast_nullable_to_non_nullable
as String,changeDescription: null == changeDescription ? _self.changeDescription : changeDescription // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EditorSnapshot].
extension EditorSnapshotPatterns on EditorSnapshot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditorSnapshot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditorSnapshot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditorSnapshot value)  $default,){
final _that = this;
switch (_that) {
case _EditorSnapshot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditorSnapshot value)?  $default,){
final _that = this;
switch (_that) {
case _EditorSnapshot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String contentMd,  DateTime timestamp,  String aiPrompt,  String changeDescription)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditorSnapshot() when $default != null:
return $default(_that.id,_that.contentMd,_that.timestamp,_that.aiPrompt,_that.changeDescription);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String contentMd,  DateTime timestamp,  String aiPrompt,  String changeDescription)  $default,) {final _that = this;
switch (_that) {
case _EditorSnapshot():
return $default(_that.id,_that.contentMd,_that.timestamp,_that.aiPrompt,_that.changeDescription);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String contentMd,  DateTime timestamp,  String aiPrompt,  String changeDescription)?  $default,) {final _that = this;
switch (_that) {
case _EditorSnapshot() when $default != null:
return $default(_that.id,_that.contentMd,_that.timestamp,_that.aiPrompt,_that.changeDescription);case _:
  return null;

}
}

}

/// @nodoc


class _EditorSnapshot implements EditorSnapshot {
  const _EditorSnapshot({required this.id, required this.contentMd, required this.timestamp, required this.aiPrompt, required this.changeDescription});
  

@override final  String id;
@override final  String contentMd;
@override final  DateTime timestamp;
@override final  String aiPrompt;
@override final  String changeDescription;

/// Create a copy of EditorSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditorSnapshotCopyWith<_EditorSnapshot> get copyWith => __$EditorSnapshotCopyWithImpl<_EditorSnapshot>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditorSnapshot&&(identical(other.id, id) || other.id == id)&&(identical(other.contentMd, contentMd) || other.contentMd == contentMd)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.aiPrompt, aiPrompt) || other.aiPrompt == aiPrompt)&&(identical(other.changeDescription, changeDescription) || other.changeDescription == changeDescription));
}


@override
int get hashCode => Object.hash(runtimeType,id,contentMd,timestamp,aiPrompt,changeDescription);

@override
String toString() {
  return 'EditorSnapshot(id: $id, contentMd: $contentMd, timestamp: $timestamp, aiPrompt: $aiPrompt, changeDescription: $changeDescription)';
}


}

/// @nodoc
abstract mixin class _$EditorSnapshotCopyWith<$Res> implements $EditorSnapshotCopyWith<$Res> {
  factory _$EditorSnapshotCopyWith(_EditorSnapshot value, $Res Function(_EditorSnapshot) _then) = __$EditorSnapshotCopyWithImpl;
@override @useResult
$Res call({
 String id, String contentMd, DateTime timestamp, String aiPrompt, String changeDescription
});




}
/// @nodoc
class __$EditorSnapshotCopyWithImpl<$Res>
    implements _$EditorSnapshotCopyWith<$Res> {
  __$EditorSnapshotCopyWithImpl(this._self, this._then);

  final _EditorSnapshot _self;
  final $Res Function(_EditorSnapshot) _then;

/// Create a copy of EditorSnapshot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? contentMd = null,Object? timestamp = null,Object? aiPrompt = null,Object? changeDescription = null,}) {
  return _then(_EditorSnapshot(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,contentMd: null == contentMd ? _self.contentMd : contentMd // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,aiPrompt: null == aiPrompt ? _self.aiPrompt : aiPrompt // ignore: cast_nullable_to_non_nullable
as String,changeDescription: null == changeDescription ? _self.changeDescription : changeDescription // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
