// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'editor_form_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EditorFormState {

 EditorStatus get status; String? get lessonId; String get title; String get contentMd; bool get isPreviewMode; bool get isDirty; String? get error;
/// Create a copy of EditorFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditorFormStateCopyWith<EditorFormState> get copyWith => _$EditorFormStateCopyWithImpl<EditorFormState>(this as EditorFormState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditorFormState&&(identical(other.status, status) || other.status == status)&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.title, title) || other.title == title)&&(identical(other.contentMd, contentMd) || other.contentMd == contentMd)&&(identical(other.isPreviewMode, isPreviewMode) || other.isPreviewMode == isPreviewMode)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,status,lessonId,title,contentMd,isPreviewMode,isDirty,error);

@override
String toString() {
  return 'EditorFormState(status: $status, lessonId: $lessonId, title: $title, contentMd: $contentMd, isPreviewMode: $isPreviewMode, isDirty: $isDirty, error: $error)';
}


}

/// @nodoc
abstract mixin class $EditorFormStateCopyWith<$Res>  {
  factory $EditorFormStateCopyWith(EditorFormState value, $Res Function(EditorFormState) _then) = _$EditorFormStateCopyWithImpl;
@useResult
$Res call({
 EditorStatus status, String? lessonId, String title, String contentMd, bool isPreviewMode, bool isDirty, String? error
});




}
/// @nodoc
class _$EditorFormStateCopyWithImpl<$Res>
    implements $EditorFormStateCopyWith<$Res> {
  _$EditorFormStateCopyWithImpl(this._self, this._then);

  final EditorFormState _self;
  final $Res Function(EditorFormState) _then;

/// Create a copy of EditorFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? lessonId = freezed,Object? title = null,Object? contentMd = null,Object? isPreviewMode = null,Object? isDirty = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EditorStatus,lessonId: freezed == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,contentMd: null == contentMd ? _self.contentMd : contentMd // ignore: cast_nullable_to_non_nullable
as String,isPreviewMode: null == isPreviewMode ? _self.isPreviewMode : isPreviewMode // ignore: cast_nullable_to_non_nullable
as bool,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EditorFormState].
extension EditorFormStatePatterns on EditorFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditorFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditorFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditorFormState value)  $default,){
final _that = this;
switch (_that) {
case _EditorFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditorFormState value)?  $default,){
final _that = this;
switch (_that) {
case _EditorFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EditorStatus status,  String? lessonId,  String title,  String contentMd,  bool isPreviewMode,  bool isDirty,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditorFormState() when $default != null:
return $default(_that.status,_that.lessonId,_that.title,_that.contentMd,_that.isPreviewMode,_that.isDirty,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EditorStatus status,  String? lessonId,  String title,  String contentMd,  bool isPreviewMode,  bool isDirty,  String? error)  $default,) {final _that = this;
switch (_that) {
case _EditorFormState():
return $default(_that.status,_that.lessonId,_that.title,_that.contentMd,_that.isPreviewMode,_that.isDirty,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EditorStatus status,  String? lessonId,  String title,  String contentMd,  bool isPreviewMode,  bool isDirty,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _EditorFormState() when $default != null:
return $default(_that.status,_that.lessonId,_that.title,_that.contentMd,_that.isPreviewMode,_that.isDirty,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _EditorFormState implements EditorFormState {
  const _EditorFormState({this.status = EditorStatus.initial, this.lessonId, this.title = '', this.contentMd = '', this.isPreviewMode = false, this.isDirty = false, this.error});
  

@override@JsonKey() final  EditorStatus status;
@override final  String? lessonId;
@override@JsonKey() final  String title;
@override@JsonKey() final  String contentMd;
@override@JsonKey() final  bool isPreviewMode;
@override@JsonKey() final  bool isDirty;
@override final  String? error;

/// Create a copy of EditorFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditorFormStateCopyWith<_EditorFormState> get copyWith => __$EditorFormStateCopyWithImpl<_EditorFormState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditorFormState&&(identical(other.status, status) || other.status == status)&&(identical(other.lessonId, lessonId) || other.lessonId == lessonId)&&(identical(other.title, title) || other.title == title)&&(identical(other.contentMd, contentMd) || other.contentMd == contentMd)&&(identical(other.isPreviewMode, isPreviewMode) || other.isPreviewMode == isPreviewMode)&&(identical(other.isDirty, isDirty) || other.isDirty == isDirty)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,status,lessonId,title,contentMd,isPreviewMode,isDirty,error);

@override
String toString() {
  return 'EditorFormState(status: $status, lessonId: $lessonId, title: $title, contentMd: $contentMd, isPreviewMode: $isPreviewMode, isDirty: $isDirty, error: $error)';
}


}

/// @nodoc
abstract mixin class _$EditorFormStateCopyWith<$Res> implements $EditorFormStateCopyWith<$Res> {
  factory _$EditorFormStateCopyWith(_EditorFormState value, $Res Function(_EditorFormState) _then) = __$EditorFormStateCopyWithImpl;
@override @useResult
$Res call({
 EditorStatus status, String? lessonId, String title, String contentMd, bool isPreviewMode, bool isDirty, String? error
});




}
/// @nodoc
class __$EditorFormStateCopyWithImpl<$Res>
    implements _$EditorFormStateCopyWith<$Res> {
  __$EditorFormStateCopyWithImpl(this._self, this._then);

  final _EditorFormState _self;
  final $Res Function(_EditorFormState) _then;

/// Create a copy of EditorFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? lessonId = freezed,Object? title = null,Object? contentMd = null,Object? isPreviewMode = null,Object? isDirty = null,Object? error = freezed,}) {
  return _then(_EditorFormState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EditorStatus,lessonId: freezed == lessonId ? _self.lessonId : lessonId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,contentMd: null == contentMd ? _self.contentMd : contentMd // ignore: cast_nullable_to_non_nullable
as String,isPreviewMode: null == isPreviewMode ? _self.isPreviewMode : isPreviewMode // ignore: cast_nullable_to_non_nullable
as bool,isDirty: null == isDirty ? _self.isDirty : isDirty // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
