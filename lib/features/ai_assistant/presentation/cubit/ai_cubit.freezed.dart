// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AiState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AiState()';
}


}

/// @nodoc
class $AiStateCopyWith<$Res>  {
$AiStateCopyWith(AiState _, $Res Function(AiState) __);
}


/// Adds pattern-matching-related methods to [AiState].
extension AiStatePatterns on AiState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _AiIdle value)?  idle,TResult Function( _AiLoading value)?  loading,TResult Function( _AiResponding value)?  responding,TResult Function( _AiError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiIdle() when idle != null:
return idle(_that);case _AiLoading() when loading != null:
return loading(_that);case _AiResponding() when responding != null:
return responding(_that);case _AiError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _AiIdle value)  idle,required TResult Function( _AiLoading value)  loading,required TResult Function( _AiResponding value)  responding,required TResult Function( _AiError value)  error,}){
final _that = this;
switch (_that) {
case _AiIdle():
return idle(_that);case _AiLoading():
return loading(_that);case _AiResponding():
return responding(_that);case _AiError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _AiIdle value)?  idle,TResult? Function( _AiLoading value)?  loading,TResult? Function( _AiResponding value)?  responding,TResult? Function( _AiError value)?  error,}){
final _that = this;
switch (_that) {
case _AiIdle() when idle != null:
return idle(_that);case _AiLoading() when loading != null:
return loading(_that);case _AiResponding() when responding != null:
return responding(_that);case _AiError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  loading,TResult Function( AiResponse response)?  responding,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiIdle() when idle != null:
return idle();case _AiLoading() when loading != null:
return loading();case _AiResponding() when responding != null:
return responding(_that.response);case _AiError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  loading,required TResult Function( AiResponse response)  responding,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _AiIdle():
return idle();case _AiLoading():
return loading();case _AiResponding():
return responding(_that.response);case _AiError():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  loading,TResult? Function( AiResponse response)?  responding,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _AiIdle() when idle != null:
return idle();case _AiLoading() when loading != null:
return loading();case _AiResponding() when responding != null:
return responding(_that.response);case _AiError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _AiIdle implements AiState {
  const _AiIdle();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AiState.idle()';
}


}




/// @nodoc


class _AiLoading implements AiState {
  const _AiLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AiState.loading()';
}


}




/// @nodoc


class _AiResponding implements AiState {
  const _AiResponding(this.response);
  

 final  AiResponse response;

/// Create a copy of AiState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiRespondingCopyWith<_AiResponding> get copyWith => __$AiRespondingCopyWithImpl<_AiResponding>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiResponding&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode => Object.hash(runtimeType,response);

@override
String toString() {
  return 'AiState.responding(response: $response)';
}


}

/// @nodoc
abstract mixin class _$AiRespondingCopyWith<$Res> implements $AiStateCopyWith<$Res> {
  factory _$AiRespondingCopyWith(_AiResponding value, $Res Function(_AiResponding) _then) = __$AiRespondingCopyWithImpl;
@useResult
$Res call({
 AiResponse response
});




}
/// @nodoc
class __$AiRespondingCopyWithImpl<$Res>
    implements _$AiRespondingCopyWith<$Res> {
  __$AiRespondingCopyWithImpl(this._self, this._then);

  final _AiResponding _self;
  final $Res Function(_AiResponding) _then;

/// Create a copy of AiState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? response = null,}) {
  return _then(_AiResponding(
null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as AiResponse,
  ));
}


}

/// @nodoc


class _AiError implements AiState {
  const _AiError(this.message);
  

 final  String message;

/// Create a copy of AiState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiErrorCopyWith<_AiError> get copyWith => __$AiErrorCopyWithImpl<_AiError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AiState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$AiErrorCopyWith<$Res> implements $AiStateCopyWith<$Res> {
  factory _$AiErrorCopyWith(_AiError value, $Res Function(_AiError) _then) = __$AiErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$AiErrorCopyWithImpl<$Res>
    implements _$AiErrorCopyWith<$Res> {
  __$AiErrorCopyWithImpl(this._self, this._then);

  final _AiError _self;
  final $Res Function(_AiError) _then;

/// Create a copy of AiState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_AiError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
