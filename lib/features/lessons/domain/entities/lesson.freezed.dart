// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lesson.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Lesson {

 String get id; String get title; String get contentMd; String? get coverImageSrc; List<Question> get questions; Map<String, String> get mermaidCharts; Map<String, AssetRef> get assets; List<String> get tags; List<String> get collectionIds; bool get isFavorite; Progress? get progress; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LessonCopyWith<Lesson> get copyWith => _$LessonCopyWithImpl<Lesson>(this as Lesson, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Lesson&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.contentMd, contentMd) || other.contentMd == contentMd)&&(identical(other.coverImageSrc, coverImageSrc) || other.coverImageSrc == coverImageSrc)&&const DeepCollectionEquality().equals(other.questions, questions)&&const DeepCollectionEquality().equals(other.mermaidCharts, mermaidCharts)&&const DeepCollectionEquality().equals(other.assets, assets)&&const DeepCollectionEquality().equals(other.tags, tags)&&const DeepCollectionEquality().equals(other.collectionIds, collectionIds)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,contentMd,coverImageSrc,const DeepCollectionEquality().hash(questions),const DeepCollectionEquality().hash(mermaidCharts),const DeepCollectionEquality().hash(assets),const DeepCollectionEquality().hash(tags),const DeepCollectionEquality().hash(collectionIds),isFavorite,progress,createdAt,updatedAt);

@override
String toString() {
  return 'Lesson(id: $id, title: $title, contentMd: $contentMd, coverImageSrc: $coverImageSrc, questions: $questions, mermaidCharts: $mermaidCharts, assets: $assets, tags: $tags, collectionIds: $collectionIds, isFavorite: $isFavorite, progress: $progress, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $LessonCopyWith<$Res>  {
  factory $LessonCopyWith(Lesson value, $Res Function(Lesson) _then) = _$LessonCopyWithImpl;
@useResult
$Res call({
 String id, String title, String contentMd, String? coverImageSrc, List<Question> questions, Map<String, String> mermaidCharts, Map<String, AssetRef> assets, List<String> tags, List<String> collectionIds, bool isFavorite, Progress? progress, DateTime createdAt, DateTime updatedAt
});


$ProgressCopyWith<$Res>? get progress;

}
/// @nodoc
class _$LessonCopyWithImpl<$Res>
    implements $LessonCopyWith<$Res> {
  _$LessonCopyWithImpl(this._self, this._then);

  final Lesson _self;
  final $Res Function(Lesson) _then;

/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? contentMd = null,Object? coverImageSrc = freezed,Object? questions = null,Object? mermaidCharts = null,Object? assets = null,Object? tags = null,Object? collectionIds = null,Object? isFavorite = null,Object? progress = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,contentMd: null == contentMd ? _self.contentMd : contentMd // ignore: cast_nullable_to_non_nullable
as String,coverImageSrc: freezed == coverImageSrc ? _self.coverImageSrc : coverImageSrc // ignore: cast_nullable_to_non_nullable
as String?,questions: null == questions ? _self.questions : questions // ignore: cast_nullable_to_non_nullable
as List<Question>,mermaidCharts: null == mermaidCharts ? _self.mermaidCharts : mermaidCharts // ignore: cast_nullable_to_non_nullable
as Map<String, String>,assets: null == assets ? _self.assets : assets // ignore: cast_nullable_to_non_nullable
as Map<String, AssetRef>,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,collectionIds: null == collectionIds ? _self.collectionIds : collectionIds // ignore: cast_nullable_to_non_nullable
as List<String>,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as Progress?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgressCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ProgressCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}


/// Adds pattern-matching-related methods to [Lesson].
extension LessonPatterns on Lesson {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Lesson value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Lesson() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Lesson value)  $default,){
final _that = this;
switch (_that) {
case _Lesson():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Lesson value)?  $default,){
final _that = this;
switch (_that) {
case _Lesson() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String contentMd,  String? coverImageSrc,  List<Question> questions,  Map<String, String> mermaidCharts,  Map<String, AssetRef> assets,  List<String> tags,  List<String> collectionIds,  bool isFavorite,  Progress? progress,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Lesson() when $default != null:
return $default(_that.id,_that.title,_that.contentMd,_that.coverImageSrc,_that.questions,_that.mermaidCharts,_that.assets,_that.tags,_that.collectionIds,_that.isFavorite,_that.progress,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String contentMd,  String? coverImageSrc,  List<Question> questions,  Map<String, String> mermaidCharts,  Map<String, AssetRef> assets,  List<String> tags,  List<String> collectionIds,  bool isFavorite,  Progress? progress,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Lesson():
return $default(_that.id,_that.title,_that.contentMd,_that.coverImageSrc,_that.questions,_that.mermaidCharts,_that.assets,_that.tags,_that.collectionIds,_that.isFavorite,_that.progress,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String contentMd,  String? coverImageSrc,  List<Question> questions,  Map<String, String> mermaidCharts,  Map<String, AssetRef> assets,  List<String> tags,  List<String> collectionIds,  bool isFavorite,  Progress? progress,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Lesson() when $default != null:
return $default(_that.id,_that.title,_that.contentMd,_that.coverImageSrc,_that.questions,_that.mermaidCharts,_that.assets,_that.tags,_that.collectionIds,_that.isFavorite,_that.progress,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _Lesson implements Lesson {
  const _Lesson({required this.id, required this.title, required this.contentMd, this.coverImageSrc, final  List<Question> questions = const [], final  Map<String, String> mermaidCharts = const {}, final  Map<String, AssetRef> assets = const {}, final  List<String> tags = const [], final  List<String> collectionIds = const [], this.isFavorite = false, this.progress, required this.createdAt, required this.updatedAt}): _questions = questions,_mermaidCharts = mermaidCharts,_assets = assets,_tags = tags,_collectionIds = collectionIds;
  

@override final  String id;
@override final  String title;
@override final  String contentMd;
@override final  String? coverImageSrc;
 final  List<Question> _questions;
@override@JsonKey() List<Question> get questions {
  if (_questions is EqualUnmodifiableListView) return _questions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_questions);
}

 final  Map<String, String> _mermaidCharts;
@override@JsonKey() Map<String, String> get mermaidCharts {
  if (_mermaidCharts is EqualUnmodifiableMapView) return _mermaidCharts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_mermaidCharts);
}

 final  Map<String, AssetRef> _assets;
@override@JsonKey() Map<String, AssetRef> get assets {
  if (_assets is EqualUnmodifiableMapView) return _assets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_assets);
}

 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

 final  List<String> _collectionIds;
@override@JsonKey() List<String> get collectionIds {
  if (_collectionIds is EqualUnmodifiableListView) return _collectionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_collectionIds);
}

@override@JsonKey() final  bool isFavorite;
@override final  Progress? progress;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LessonCopyWith<_Lesson> get copyWith => __$LessonCopyWithImpl<_Lesson>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Lesson&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.contentMd, contentMd) || other.contentMd == contentMd)&&(identical(other.coverImageSrc, coverImageSrc) || other.coverImageSrc == coverImageSrc)&&const DeepCollectionEquality().equals(other._questions, _questions)&&const DeepCollectionEquality().equals(other._mermaidCharts, _mermaidCharts)&&const DeepCollectionEquality().equals(other._assets, _assets)&&const DeepCollectionEquality().equals(other._tags, _tags)&&const DeepCollectionEquality().equals(other._collectionIds, _collectionIds)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,contentMd,coverImageSrc,const DeepCollectionEquality().hash(_questions),const DeepCollectionEquality().hash(_mermaidCharts),const DeepCollectionEquality().hash(_assets),const DeepCollectionEquality().hash(_tags),const DeepCollectionEquality().hash(_collectionIds),isFavorite,progress,createdAt,updatedAt);

@override
String toString() {
  return 'Lesson(id: $id, title: $title, contentMd: $contentMd, coverImageSrc: $coverImageSrc, questions: $questions, mermaidCharts: $mermaidCharts, assets: $assets, tags: $tags, collectionIds: $collectionIds, isFavorite: $isFavorite, progress: $progress, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$LessonCopyWith<$Res> implements $LessonCopyWith<$Res> {
  factory _$LessonCopyWith(_Lesson value, $Res Function(_Lesson) _then) = __$LessonCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String contentMd, String? coverImageSrc, List<Question> questions, Map<String, String> mermaidCharts, Map<String, AssetRef> assets, List<String> tags, List<String> collectionIds, bool isFavorite, Progress? progress, DateTime createdAt, DateTime updatedAt
});


@override $ProgressCopyWith<$Res>? get progress;

}
/// @nodoc
class __$LessonCopyWithImpl<$Res>
    implements _$LessonCopyWith<$Res> {
  __$LessonCopyWithImpl(this._self, this._then);

  final _Lesson _self;
  final $Res Function(_Lesson) _then;

/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? contentMd = null,Object? coverImageSrc = freezed,Object? questions = null,Object? mermaidCharts = null,Object? assets = null,Object? tags = null,Object? collectionIds = null,Object? isFavorite = null,Object? progress = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_Lesson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,contentMd: null == contentMd ? _self.contentMd : contentMd // ignore: cast_nullable_to_non_nullable
as String,coverImageSrc: freezed == coverImageSrc ? _self.coverImageSrc : coverImageSrc // ignore: cast_nullable_to_non_nullable
as String?,questions: null == questions ? _self._questions : questions // ignore: cast_nullable_to_non_nullable
as List<Question>,mermaidCharts: null == mermaidCharts ? _self._mermaidCharts : mermaidCharts // ignore: cast_nullable_to_non_nullable
as Map<String, String>,assets: null == assets ? _self._assets : assets // ignore: cast_nullable_to_non_nullable
as Map<String, AssetRef>,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,collectionIds: null == collectionIds ? _self._collectionIds : collectionIds // ignore: cast_nullable_to_non_nullable
as List<String>,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as Progress?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of Lesson
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgressCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ProgressCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}
}

/// @nodoc
mixin _$AssetRef {

 String get type;// 'image' | 'audio'
 String get src; String? get alt; String? get caption;
/// Create a copy of AssetRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssetRefCopyWith<AssetRef> get copyWith => _$AssetRefCopyWithImpl<AssetRef>(this as AssetRef, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssetRef&&(identical(other.type, type) || other.type == type)&&(identical(other.src, src) || other.src == src)&&(identical(other.alt, alt) || other.alt == alt)&&(identical(other.caption, caption) || other.caption == caption));
}


@override
int get hashCode => Object.hash(runtimeType,type,src,alt,caption);

@override
String toString() {
  return 'AssetRef(type: $type, src: $src, alt: $alt, caption: $caption)';
}


}

/// @nodoc
abstract mixin class $AssetRefCopyWith<$Res>  {
  factory $AssetRefCopyWith(AssetRef value, $Res Function(AssetRef) _then) = _$AssetRefCopyWithImpl;
@useResult
$Res call({
 String type, String src, String? alt, String? caption
});




}
/// @nodoc
class _$AssetRefCopyWithImpl<$Res>
    implements $AssetRefCopyWith<$Res> {
  _$AssetRefCopyWithImpl(this._self, this._then);

  final AssetRef _self;
  final $Res Function(AssetRef) _then;

/// Create a copy of AssetRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? src = null,Object? alt = freezed,Object? caption = freezed,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,src: null == src ? _self.src : src // ignore: cast_nullable_to_non_nullable
as String,alt: freezed == alt ? _self.alt : alt // ignore: cast_nullable_to_non_nullable
as String?,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AssetRef].
extension AssetRefPatterns on AssetRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssetRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssetRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssetRef value)  $default,){
final _that = this;
switch (_that) {
case _AssetRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssetRef value)?  $default,){
final _that = this;
switch (_that) {
case _AssetRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String src,  String? alt,  String? caption)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssetRef() when $default != null:
return $default(_that.type,_that.src,_that.alt,_that.caption);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String src,  String? alt,  String? caption)  $default,) {final _that = this;
switch (_that) {
case _AssetRef():
return $default(_that.type,_that.src,_that.alt,_that.caption);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String src,  String? alt,  String? caption)?  $default,) {final _that = this;
switch (_that) {
case _AssetRef() when $default != null:
return $default(_that.type,_that.src,_that.alt,_that.caption);case _:
  return null;

}
}

}

/// @nodoc


class _AssetRef implements AssetRef {
  const _AssetRef({required this.type, required this.src, this.alt, this.caption});
  

@override final  String type;
// 'image' | 'audio'
@override final  String src;
@override final  String? alt;
@override final  String? caption;

/// Create a copy of AssetRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssetRefCopyWith<_AssetRef> get copyWith => __$AssetRefCopyWithImpl<_AssetRef>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssetRef&&(identical(other.type, type) || other.type == type)&&(identical(other.src, src) || other.src == src)&&(identical(other.alt, alt) || other.alt == alt)&&(identical(other.caption, caption) || other.caption == caption));
}


@override
int get hashCode => Object.hash(runtimeType,type,src,alt,caption);

@override
String toString() {
  return 'AssetRef(type: $type, src: $src, alt: $alt, caption: $caption)';
}


}

/// @nodoc
abstract mixin class _$AssetRefCopyWith<$Res> implements $AssetRefCopyWith<$Res> {
  factory _$AssetRefCopyWith(_AssetRef value, $Res Function(_AssetRef) _then) = __$AssetRefCopyWithImpl;
@override @useResult
$Res call({
 String type, String src, String? alt, String? caption
});




}
/// @nodoc
class __$AssetRefCopyWithImpl<$Res>
    implements _$AssetRefCopyWith<$Res> {
  __$AssetRefCopyWithImpl(this._self, this._then);

  final _AssetRef _self;
  final $Res Function(_AssetRef) _then;

/// Create a copy of AssetRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? src = null,Object? alt = freezed,Object? caption = freezed,}) {
  return _then(_AssetRef(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,src: null == src ? _self.src : src // ignore: cast_nullable_to_non_nullable
as String,alt: freezed == alt ? _self.alt : alt // ignore: cast_nullable_to_non_nullable
as String?,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
