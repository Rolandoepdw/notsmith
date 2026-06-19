// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'question.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Question {

 String get id; String get prompt; String? get explanationCorrect; String? get explanationIncorrect;
/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestionCopyWith<Question> get copyWith => _$QuestionCopyWithImpl<Question>(this as Question, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Question&&(identical(other.id, id) || other.id == id)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.explanationCorrect, explanationCorrect) || other.explanationCorrect == explanationCorrect)&&(identical(other.explanationIncorrect, explanationIncorrect) || other.explanationIncorrect == explanationIncorrect));
}


@override
int get hashCode => Object.hash(runtimeType,id,prompt,explanationCorrect,explanationIncorrect);

@override
String toString() {
  return 'Question(id: $id, prompt: $prompt, explanationCorrect: $explanationCorrect, explanationIncorrect: $explanationIncorrect)';
}


}

/// @nodoc
abstract mixin class $QuestionCopyWith<$Res>  {
  factory $QuestionCopyWith(Question value, $Res Function(Question) _then) = _$QuestionCopyWithImpl;
@useResult
$Res call({
 String id, String prompt, String? explanationCorrect, String? explanationIncorrect
});




}
/// @nodoc
class _$QuestionCopyWithImpl<$Res>
    implements $QuestionCopyWith<$Res> {
  _$QuestionCopyWithImpl(this._self, this._then);

  final Question _self;
  final $Res Function(Question) _then;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? prompt = null,Object? explanationCorrect = freezed,Object? explanationIncorrect = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,explanationCorrect: freezed == explanationCorrect ? _self.explanationCorrect : explanationCorrect // ignore: cast_nullable_to_non_nullable
as String?,explanationIncorrect: freezed == explanationIncorrect ? _self.explanationIncorrect : explanationIncorrect // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Question].
extension QuestionPatterns on Question {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MultipleChoiceQuestion value)?  multipleChoice,TResult Function( TrueFalseQuestion value)?  trueFalse,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MultipleChoiceQuestion() when multipleChoice != null:
return multipleChoice(_that);case TrueFalseQuestion() when trueFalse != null:
return trueFalse(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MultipleChoiceQuestion value)  multipleChoice,required TResult Function( TrueFalseQuestion value)  trueFalse,}){
final _that = this;
switch (_that) {
case MultipleChoiceQuestion():
return multipleChoice(_that);case TrueFalseQuestion():
return trueFalse(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MultipleChoiceQuestion value)?  multipleChoice,TResult? Function( TrueFalseQuestion value)?  trueFalse,}){
final _that = this;
switch (_that) {
case MultipleChoiceQuestion() when multipleChoice != null:
return multipleChoice(_that);case TrueFalseQuestion() when trueFalse != null:
return trueFalse(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String id,  String prompt,  List<String> options,  int correctOptionIndex,  String? explanationCorrect,  String? explanationIncorrect)?  multipleChoice,TResult Function( String id,  String prompt,  bool correctAnswer,  String? explanationCorrect,  String? explanationIncorrect)?  trueFalse,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MultipleChoiceQuestion() when multipleChoice != null:
return multipleChoice(_that.id,_that.prompt,_that.options,_that.correctOptionIndex,_that.explanationCorrect,_that.explanationIncorrect);case TrueFalseQuestion() when trueFalse != null:
return trueFalse(_that.id,_that.prompt,_that.correctAnswer,_that.explanationCorrect,_that.explanationIncorrect);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String id,  String prompt,  List<String> options,  int correctOptionIndex,  String? explanationCorrect,  String? explanationIncorrect)  multipleChoice,required TResult Function( String id,  String prompt,  bool correctAnswer,  String? explanationCorrect,  String? explanationIncorrect)  trueFalse,}) {final _that = this;
switch (_that) {
case MultipleChoiceQuestion():
return multipleChoice(_that.id,_that.prompt,_that.options,_that.correctOptionIndex,_that.explanationCorrect,_that.explanationIncorrect);case TrueFalseQuestion():
return trueFalse(_that.id,_that.prompt,_that.correctAnswer,_that.explanationCorrect,_that.explanationIncorrect);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String id,  String prompt,  List<String> options,  int correctOptionIndex,  String? explanationCorrect,  String? explanationIncorrect)?  multipleChoice,TResult? Function( String id,  String prompt,  bool correctAnswer,  String? explanationCorrect,  String? explanationIncorrect)?  trueFalse,}) {final _that = this;
switch (_that) {
case MultipleChoiceQuestion() when multipleChoice != null:
return multipleChoice(_that.id,_that.prompt,_that.options,_that.correctOptionIndex,_that.explanationCorrect,_that.explanationIncorrect);case TrueFalseQuestion() when trueFalse != null:
return trueFalse(_that.id,_that.prompt,_that.correctAnswer,_that.explanationCorrect,_that.explanationIncorrect);case _:
  return null;

}
}

}

/// @nodoc


class MultipleChoiceQuestion implements Question {
  const MultipleChoiceQuestion({required this.id, required this.prompt, required final  List<String> options, required this.correctOptionIndex, this.explanationCorrect, this.explanationIncorrect}): _options = options;
  

@override final  String id;
@override final  String prompt;
 final  List<String> _options;
 List<String> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

 final  int correctOptionIndex;
@override final  String? explanationCorrect;
@override final  String? explanationIncorrect;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MultipleChoiceQuestionCopyWith<MultipleChoiceQuestion> get copyWith => _$MultipleChoiceQuestionCopyWithImpl<MultipleChoiceQuestion>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MultipleChoiceQuestion&&(identical(other.id, id) || other.id == id)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&const DeepCollectionEquality().equals(other._options, _options)&&(identical(other.correctOptionIndex, correctOptionIndex) || other.correctOptionIndex == correctOptionIndex)&&(identical(other.explanationCorrect, explanationCorrect) || other.explanationCorrect == explanationCorrect)&&(identical(other.explanationIncorrect, explanationIncorrect) || other.explanationIncorrect == explanationIncorrect));
}


@override
int get hashCode => Object.hash(runtimeType,id,prompt,const DeepCollectionEquality().hash(_options),correctOptionIndex,explanationCorrect,explanationIncorrect);

@override
String toString() {
  return 'Question.multipleChoice(id: $id, prompt: $prompt, options: $options, correctOptionIndex: $correctOptionIndex, explanationCorrect: $explanationCorrect, explanationIncorrect: $explanationIncorrect)';
}


}

/// @nodoc
abstract mixin class $MultipleChoiceQuestionCopyWith<$Res> implements $QuestionCopyWith<$Res> {
  factory $MultipleChoiceQuestionCopyWith(MultipleChoiceQuestion value, $Res Function(MultipleChoiceQuestion) _then) = _$MultipleChoiceQuestionCopyWithImpl;
@override @useResult
$Res call({
 String id, String prompt, List<String> options, int correctOptionIndex, String? explanationCorrect, String? explanationIncorrect
});




}
/// @nodoc
class _$MultipleChoiceQuestionCopyWithImpl<$Res>
    implements $MultipleChoiceQuestionCopyWith<$Res> {
  _$MultipleChoiceQuestionCopyWithImpl(this._self, this._then);

  final MultipleChoiceQuestion _self;
  final $Res Function(MultipleChoiceQuestion) _then;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? prompt = null,Object? options = null,Object? correctOptionIndex = null,Object? explanationCorrect = freezed,Object? explanationIncorrect = freezed,}) {
  return _then(MultipleChoiceQuestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<String>,correctOptionIndex: null == correctOptionIndex ? _self.correctOptionIndex : correctOptionIndex // ignore: cast_nullable_to_non_nullable
as int,explanationCorrect: freezed == explanationCorrect ? _self.explanationCorrect : explanationCorrect // ignore: cast_nullable_to_non_nullable
as String?,explanationIncorrect: freezed == explanationIncorrect ? _self.explanationIncorrect : explanationIncorrect // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class TrueFalseQuestion implements Question {
  const TrueFalseQuestion({required this.id, required this.prompt, required this.correctAnswer, this.explanationCorrect, this.explanationIncorrect});
  

@override final  String id;
@override final  String prompt;
 final  bool correctAnswer;
@override final  String? explanationCorrect;
@override final  String? explanationIncorrect;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrueFalseQuestionCopyWith<TrueFalseQuestion> get copyWith => _$TrueFalseQuestionCopyWithImpl<TrueFalseQuestion>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrueFalseQuestion&&(identical(other.id, id) || other.id == id)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.correctAnswer, correctAnswer) || other.correctAnswer == correctAnswer)&&(identical(other.explanationCorrect, explanationCorrect) || other.explanationCorrect == explanationCorrect)&&(identical(other.explanationIncorrect, explanationIncorrect) || other.explanationIncorrect == explanationIncorrect));
}


@override
int get hashCode => Object.hash(runtimeType,id,prompt,correctAnswer,explanationCorrect,explanationIncorrect);

@override
String toString() {
  return 'Question.trueFalse(id: $id, prompt: $prompt, correctAnswer: $correctAnswer, explanationCorrect: $explanationCorrect, explanationIncorrect: $explanationIncorrect)';
}


}

/// @nodoc
abstract mixin class $TrueFalseQuestionCopyWith<$Res> implements $QuestionCopyWith<$Res> {
  factory $TrueFalseQuestionCopyWith(TrueFalseQuestion value, $Res Function(TrueFalseQuestion) _then) = _$TrueFalseQuestionCopyWithImpl;
@override @useResult
$Res call({
 String id, String prompt, bool correctAnswer, String? explanationCorrect, String? explanationIncorrect
});




}
/// @nodoc
class _$TrueFalseQuestionCopyWithImpl<$Res>
    implements $TrueFalseQuestionCopyWith<$Res> {
  _$TrueFalseQuestionCopyWithImpl(this._self, this._then);

  final TrueFalseQuestion _self;
  final $Res Function(TrueFalseQuestion) _then;

/// Create a copy of Question
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? prompt = null,Object? correctAnswer = null,Object? explanationCorrect = freezed,Object? explanationIncorrect = freezed,}) {
  return _then(TrueFalseQuestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,prompt: null == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String,correctAnswer: null == correctAnswer ? _self.correctAnswer : correctAnswer // ignore: cast_nullable_to_non_nullable
as bool,explanationCorrect: freezed == explanationCorrect ? _self.explanationCorrect : explanationCorrect // ignore: cast_nullable_to_non_nullable
as String?,explanationIncorrect: freezed == explanationIncorrect ? _self.explanationIncorrect : explanationIncorrect // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
