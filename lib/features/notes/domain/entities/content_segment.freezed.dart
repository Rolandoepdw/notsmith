// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content_segment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ContentSegment {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContentSegment);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ContentSegment()';
}


}

/// @nodoc
class $ContentSegmentCopyWith<$Res>  {
$ContentSegmentCopyWith(ContentSegment _, $Res Function(ContentSegment) __);
}


/// Adds pattern-matching-related methods to [ContentSegment].
extension ContentSegmentPatterns on ContentSegment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TextSegment value)?  text,TResult Function( QuestionSegment value)?  question,TResult Function( MermaidSegment value)?  mermaid,TResult Function( ImageSegment value)?  image,TResult Function( AudioSegment value)?  audio,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TextSegment() when text != null:
return text(_that);case QuestionSegment() when question != null:
return question(_that);case MermaidSegment() when mermaid != null:
return mermaid(_that);case ImageSegment() when image != null:
return image(_that);case AudioSegment() when audio != null:
return audio(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TextSegment value)  text,required TResult Function( QuestionSegment value)  question,required TResult Function( MermaidSegment value)  mermaid,required TResult Function( ImageSegment value)  image,required TResult Function( AudioSegment value)  audio,}){
final _that = this;
switch (_that) {
case TextSegment():
return text(_that);case QuestionSegment():
return question(_that);case MermaidSegment():
return mermaid(_that);case ImageSegment():
return image(_that);case AudioSegment():
return audio(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TextSegment value)?  text,TResult? Function( QuestionSegment value)?  question,TResult? Function( MermaidSegment value)?  mermaid,TResult? Function( ImageSegment value)?  image,TResult? Function( AudioSegment value)?  audio,}){
final _that = this;
switch (_that) {
case TextSegment() when text != null:
return text(_that);case QuestionSegment() when question != null:
return question(_that);case MermaidSegment() when mermaid != null:
return mermaid(_that);case ImageSegment() when image != null:
return image(_that);case AudioSegment() when audio != null:
return audio(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String markdown)?  text,TResult Function( String questionId)?  question,TResult Function( String chartId)?  mermaid,TResult Function( String assetId)?  image,TResult Function( String assetId)?  audio,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TextSegment() when text != null:
return text(_that.markdown);case QuestionSegment() when question != null:
return question(_that.questionId);case MermaidSegment() when mermaid != null:
return mermaid(_that.chartId);case ImageSegment() when image != null:
return image(_that.assetId);case AudioSegment() when audio != null:
return audio(_that.assetId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String markdown)  text,required TResult Function( String questionId)  question,required TResult Function( String chartId)  mermaid,required TResult Function( String assetId)  image,required TResult Function( String assetId)  audio,}) {final _that = this;
switch (_that) {
case TextSegment():
return text(_that.markdown);case QuestionSegment():
return question(_that.questionId);case MermaidSegment():
return mermaid(_that.chartId);case ImageSegment():
return image(_that.assetId);case AudioSegment():
return audio(_that.assetId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String markdown)?  text,TResult? Function( String questionId)?  question,TResult? Function( String chartId)?  mermaid,TResult? Function( String assetId)?  image,TResult? Function( String assetId)?  audio,}) {final _that = this;
switch (_that) {
case TextSegment() when text != null:
return text(_that.markdown);case QuestionSegment() when question != null:
return question(_that.questionId);case MermaidSegment() when mermaid != null:
return mermaid(_that.chartId);case ImageSegment() when image != null:
return image(_that.assetId);case AudioSegment() when audio != null:
return audio(_that.assetId);case _:
  return null;

}
}

}

/// @nodoc


class TextSegment implements ContentSegment {
  const TextSegment({required this.markdown});
  

 final  String markdown;

/// Create a copy of ContentSegment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TextSegmentCopyWith<TextSegment> get copyWith => _$TextSegmentCopyWithImpl<TextSegment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TextSegment&&(identical(other.markdown, markdown) || other.markdown == markdown));
}


@override
int get hashCode => Object.hash(runtimeType,markdown);

@override
String toString() {
  return 'ContentSegment.text(markdown: $markdown)';
}


}

/// @nodoc
abstract mixin class $TextSegmentCopyWith<$Res> implements $ContentSegmentCopyWith<$Res> {
  factory $TextSegmentCopyWith(TextSegment value, $Res Function(TextSegment) _then) = _$TextSegmentCopyWithImpl;
@useResult
$Res call({
 String markdown
});




}
/// @nodoc
class _$TextSegmentCopyWithImpl<$Res>
    implements $TextSegmentCopyWith<$Res> {
  _$TextSegmentCopyWithImpl(this._self, this._then);

  final TextSegment _self;
  final $Res Function(TextSegment) _then;

/// Create a copy of ContentSegment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? markdown = null,}) {
  return _then(TextSegment(
markdown: null == markdown ? _self.markdown : markdown // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class QuestionSegment implements ContentSegment {
  const QuestionSegment({required this.questionId});
  

 final  String questionId;

/// Create a copy of ContentSegment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionSegmentCopyWith<QuestionSegment> get copyWith => _$QuestionSegmentCopyWithImpl<QuestionSegment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestionSegment&&(identical(other.questionId, questionId) || other.questionId == questionId));
}


@override
int get hashCode => Object.hash(runtimeType,questionId);

@override
String toString() {
  return 'ContentSegment.question(questionId: $questionId)';
}


}

/// @nodoc
abstract mixin class $QuestionSegmentCopyWith<$Res> implements $ContentSegmentCopyWith<$Res> {
  factory $QuestionSegmentCopyWith(QuestionSegment value, $Res Function(QuestionSegment) _then) = _$QuestionSegmentCopyWithImpl;
@useResult
$Res call({
 String questionId
});




}
/// @nodoc
class _$QuestionSegmentCopyWithImpl<$Res>
    implements $QuestionSegmentCopyWith<$Res> {
  _$QuestionSegmentCopyWithImpl(this._self, this._then);

  final QuestionSegment _self;
  final $Res Function(QuestionSegment) _then;

/// Create a copy of ContentSegment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? questionId = null,}) {
  return _then(QuestionSegment(
questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class MermaidSegment implements ContentSegment {
  const MermaidSegment({required this.chartId});
  

 final  String chartId;

/// Create a copy of ContentSegment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MermaidSegmentCopyWith<MermaidSegment> get copyWith => _$MermaidSegmentCopyWithImpl<MermaidSegment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MermaidSegment&&(identical(other.chartId, chartId) || other.chartId == chartId));
}


@override
int get hashCode => Object.hash(runtimeType,chartId);

@override
String toString() {
  return 'ContentSegment.mermaid(chartId: $chartId)';
}


}

/// @nodoc
abstract mixin class $MermaidSegmentCopyWith<$Res> implements $ContentSegmentCopyWith<$Res> {
  factory $MermaidSegmentCopyWith(MermaidSegment value, $Res Function(MermaidSegment) _then) = _$MermaidSegmentCopyWithImpl;
@useResult
$Res call({
 String chartId
});




}
/// @nodoc
class _$MermaidSegmentCopyWithImpl<$Res>
    implements $MermaidSegmentCopyWith<$Res> {
  _$MermaidSegmentCopyWithImpl(this._self, this._then);

  final MermaidSegment _self;
  final $Res Function(MermaidSegment) _then;

/// Create a copy of ContentSegment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chartId = null,}) {
  return _then(MermaidSegment(
chartId: null == chartId ? _self.chartId : chartId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ImageSegment implements ContentSegment {
  const ImageSegment({required this.assetId});
  

 final  String assetId;

/// Create a copy of ContentSegment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageSegmentCopyWith<ImageSegment> get copyWith => _$ImageSegmentCopyWithImpl<ImageSegment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageSegment&&(identical(other.assetId, assetId) || other.assetId == assetId));
}


@override
int get hashCode => Object.hash(runtimeType,assetId);

@override
String toString() {
  return 'ContentSegment.image(assetId: $assetId)';
}


}

/// @nodoc
abstract mixin class $ImageSegmentCopyWith<$Res> implements $ContentSegmentCopyWith<$Res> {
  factory $ImageSegmentCopyWith(ImageSegment value, $Res Function(ImageSegment) _then) = _$ImageSegmentCopyWithImpl;
@useResult
$Res call({
 String assetId
});




}
/// @nodoc
class _$ImageSegmentCopyWithImpl<$Res>
    implements $ImageSegmentCopyWith<$Res> {
  _$ImageSegmentCopyWithImpl(this._self, this._then);

  final ImageSegment _self;
  final $Res Function(ImageSegment) _then;

/// Create a copy of ContentSegment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? assetId = null,}) {
  return _then(ImageSegment(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AudioSegment implements ContentSegment {
  const AudioSegment({required this.assetId});
  

 final  String assetId;

/// Create a copy of ContentSegment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioSegmentCopyWith<AudioSegment> get copyWith => _$AudioSegmentCopyWithImpl<AudioSegment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioSegment&&(identical(other.assetId, assetId) || other.assetId == assetId));
}


@override
int get hashCode => Object.hash(runtimeType,assetId);

@override
String toString() {
  return 'ContentSegment.audio(assetId: $assetId)';
}


}

/// @nodoc
abstract mixin class $AudioSegmentCopyWith<$Res> implements $ContentSegmentCopyWith<$Res> {
  factory $AudioSegmentCopyWith(AudioSegment value, $Res Function(AudioSegment) _then) = _$AudioSegmentCopyWithImpl;
@useResult
$Res call({
 String assetId
});




}
/// @nodoc
class _$AudioSegmentCopyWithImpl<$Res>
    implements $AudioSegmentCopyWith<$Res> {
  _$AudioSegmentCopyWithImpl(this._self, this._then);

  final AudioSegment _self;
  final $Res Function(AudioSegment) _then;

/// Create a copy of ContentSegment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? assetId = null,}) {
  return _then(AudioSegment(
assetId: null == assetId ? _self.assetId : assetId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
