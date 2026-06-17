// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'import_export_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImportExportState {

 ImportExportStatus get status; String? get filePath; String? get error;
/// Create a copy of ImportExportState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportExportStateCopyWith<ImportExportState> get copyWith => _$ImportExportStateCopyWithImpl<ImportExportState>(this as ImportExportState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportExportState&&(identical(other.status, status) || other.status == status)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,status,filePath,error);

@override
String toString() {
  return 'ImportExportState(status: $status, filePath: $filePath, error: $error)';
}


}

/// @nodoc
abstract mixin class $ImportExportStateCopyWith<$Res>  {
  factory $ImportExportStateCopyWith(ImportExportState value, $Res Function(ImportExportState) _then) = _$ImportExportStateCopyWithImpl;
@useResult
$Res call({
 ImportExportStatus status, String? filePath, String? error
});




}
/// @nodoc
class _$ImportExportStateCopyWithImpl<$Res>
    implements $ImportExportStateCopyWith<$Res> {
  _$ImportExportStateCopyWithImpl(this._self, this._then);

  final ImportExportState _self;
  final $Res Function(ImportExportState) _then;

/// Create a copy of ImportExportState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? filePath = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ImportExportStatus,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportExportState].
extension ImportExportStatePatterns on ImportExportState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportExportState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportExportState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportExportState value)  $default,){
final _that = this;
switch (_that) {
case _ImportExportState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportExportState value)?  $default,){
final _that = this;
switch (_that) {
case _ImportExportState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ImportExportStatus status,  String? filePath,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportExportState() when $default != null:
return $default(_that.status,_that.filePath,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ImportExportStatus status,  String? filePath,  String? error)  $default,) {final _that = this;
switch (_that) {
case _ImportExportState():
return $default(_that.status,_that.filePath,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ImportExportStatus status,  String? filePath,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _ImportExportState() when $default != null:
return $default(_that.status,_that.filePath,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ImportExportState implements ImportExportState {
  const _ImportExportState({this.status = ImportExportStatus.initial, this.filePath, this.error});
  

@override@JsonKey() final  ImportExportStatus status;
@override final  String? filePath;
@override final  String? error;

/// Create a copy of ImportExportState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportExportStateCopyWith<_ImportExportState> get copyWith => __$ImportExportStateCopyWithImpl<_ImportExportState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportExportState&&(identical(other.status, status) || other.status == status)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,status,filePath,error);

@override
String toString() {
  return 'ImportExportState(status: $status, filePath: $filePath, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ImportExportStateCopyWith<$Res> implements $ImportExportStateCopyWith<$Res> {
  factory _$ImportExportStateCopyWith(_ImportExportState value, $Res Function(_ImportExportState) _then) = __$ImportExportStateCopyWithImpl;
@override @useResult
$Res call({
 ImportExportStatus status, String? filePath, String? error
});




}
/// @nodoc
class __$ImportExportStateCopyWithImpl<$Res>
    implements _$ImportExportStateCopyWith<$Res> {
  __$ImportExportStateCopyWithImpl(this._self, this._then);

  final _ImportExportState _self;
  final $Res Function(_ImportExportState) _then;

/// Create a copy of ImportExportState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? filePath = freezed,Object? error = freezed,}) {
  return _then(_ImportExportState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ImportExportStatus,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
