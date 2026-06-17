// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backup_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BackupDto {

 String get id; String get userId; String get fileId; String get fileName; int? get fileSize; int get createdAt; String get status;
/// Create a copy of BackupDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupDtoCopyWith<BackupDto> get copyWith => _$BackupDtoCopyWithImpl<BackupDto>(this as BackupDto, _$identity);

  /// Serializes this BackupDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,fileId,fileName,fileSize,createdAt,status);

@override
String toString() {
  return 'BackupDto(id: $id, userId: $userId, fileId: $fileId, fileName: $fileName, fileSize: $fileSize, createdAt: $createdAt, status: $status)';
}


}

/// @nodoc
abstract mixin class $BackupDtoCopyWith<$Res>  {
  factory $BackupDtoCopyWith(BackupDto value, $Res Function(BackupDto) _then) = _$BackupDtoCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String fileId, String fileName, int? fileSize, int createdAt, String status
});




}
/// @nodoc
class _$BackupDtoCopyWithImpl<$Res>
    implements $BackupDtoCopyWith<$Res> {
  _$BackupDtoCopyWithImpl(this._self, this._then);

  final BackupDto _self;
  final $Res Function(BackupDto) _then;

/// Create a copy of BackupDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? fileId = null,Object? fileName = null,Object? fileSize = freezed,Object? createdAt = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,fileId: null == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,fileSize: freezed == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupDto].
extension BackupDtoPatterns on BackupDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupDto value)  $default,){
final _that = this;
switch (_that) {
case _BackupDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupDto value)?  $default,){
final _that = this;
switch (_that) {
case _BackupDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String fileId,  String fileName,  int? fileSize,  int createdAt,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupDto() when $default != null:
return $default(_that.id,_that.userId,_that.fileId,_that.fileName,_that.fileSize,_that.createdAt,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String fileId,  String fileName,  int? fileSize,  int createdAt,  String status)  $default,) {final _that = this;
switch (_that) {
case _BackupDto():
return $default(_that.id,_that.userId,_that.fileId,_that.fileName,_that.fileSize,_that.createdAt,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String fileId,  String fileName,  int? fileSize,  int createdAt,  String status)?  $default,) {final _that = this;
switch (_that) {
case _BackupDto() when $default != null:
return $default(_that.id,_that.userId,_that.fileId,_that.fileName,_that.fileSize,_that.createdAt,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackupDto implements BackupDto {
  const _BackupDto({required this.id, required this.userId, required this.fileId, required this.fileName, this.fileSize, required this.createdAt, this.status = 'completed'});
  factory _BackupDto.fromJson(Map<String, dynamic> json) => _$BackupDtoFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String fileId;
@override final  String fileName;
@override final  int? fileSize;
@override final  int createdAt;
@override@JsonKey() final  String status;

/// Create a copy of BackupDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupDtoCopyWith<_BackupDto> get copyWith => __$BackupDtoCopyWithImpl<_BackupDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackupDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupDto&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.fileId, fileId) || other.fileId == fileId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.fileSize, fileSize) || other.fileSize == fileSize)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,fileId,fileName,fileSize,createdAt,status);

@override
String toString() {
  return 'BackupDto(id: $id, userId: $userId, fileId: $fileId, fileName: $fileName, fileSize: $fileSize, createdAt: $createdAt, status: $status)';
}


}

/// @nodoc
abstract mixin class _$BackupDtoCopyWith<$Res> implements $BackupDtoCopyWith<$Res> {
  factory _$BackupDtoCopyWith(_BackupDto value, $Res Function(_BackupDto) _then) = __$BackupDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String fileId, String fileName, int? fileSize, int createdAt, String status
});




}
/// @nodoc
class __$BackupDtoCopyWithImpl<$Res>
    implements _$BackupDtoCopyWith<$Res> {
  __$BackupDtoCopyWithImpl(this._self, this._then);

  final _BackupDto _self;
  final $Res Function(_BackupDto) _then;

/// Create a copy of BackupDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? fileId = null,Object? fileName = null,Object? fileSize = freezed,Object? createdAt = null,Object? status = null,}) {
  return _then(_BackupDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,fileId: null == fileId ? _self.fileId : fileId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,fileSize: freezed == fileSize ? _self.fileSize : fileSize // ignore: cast_nullable_to_non_nullable
as int?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
