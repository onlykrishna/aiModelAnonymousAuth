// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_session_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChatSessionModel {

 String get modelId; String get modelName; List<ChatMessageModel> get messages; bool get isTyping;
/// Create a copy of ChatSessionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatSessionModelCopyWith<ChatSessionModel> get copyWith => _$ChatSessionModelCopyWithImpl<ChatSessionModel>(this as ChatSessionModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatSessionModel&&(identical(other.modelId, modelId) || other.modelId == modelId)&&(identical(other.modelName, modelName) || other.modelName == modelName)&&const DeepCollectionEquality().equals(other.messages, messages)&&(identical(other.isTyping, isTyping) || other.isTyping == isTyping));
}


@override
int get hashCode => Object.hash(runtimeType,modelId,modelName,const DeepCollectionEquality().hash(messages),isTyping);

@override
String toString() {
  return 'ChatSessionModel(modelId: $modelId, modelName: $modelName, messages: $messages, isTyping: $isTyping)';
}


}

/// @nodoc
abstract mixin class $ChatSessionModelCopyWith<$Res>  {
  factory $ChatSessionModelCopyWith(ChatSessionModel value, $Res Function(ChatSessionModel) _then) = _$ChatSessionModelCopyWithImpl;
@useResult
$Res call({
 String modelId, String modelName, List<ChatMessageModel> messages, bool isTyping
});




}
/// @nodoc
class _$ChatSessionModelCopyWithImpl<$Res>
    implements $ChatSessionModelCopyWith<$Res> {
  _$ChatSessionModelCopyWithImpl(this._self, this._then);

  final ChatSessionModel _self;
  final $Res Function(ChatSessionModel) _then;

/// Create a copy of ChatSessionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? modelId = null,Object? modelName = null,Object? messages = null,Object? isTyping = null,}) {
  return _then(_self.copyWith(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String,modelName: null == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String,messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<ChatMessageModel>,isTyping: null == isTyping ? _self.isTyping : isTyping // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatSessionModel].
extension ChatSessionModelPatterns on ChatSessionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatSessionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatSessionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatSessionModel value)  $default,){
final _that = this;
switch (_that) {
case _ChatSessionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatSessionModel value)?  $default,){
final _that = this;
switch (_that) {
case _ChatSessionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String modelId,  String modelName,  List<ChatMessageModel> messages,  bool isTyping)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatSessionModel() when $default != null:
return $default(_that.modelId,_that.modelName,_that.messages,_that.isTyping);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String modelId,  String modelName,  List<ChatMessageModel> messages,  bool isTyping)  $default,) {final _that = this;
switch (_that) {
case _ChatSessionModel():
return $default(_that.modelId,_that.modelName,_that.messages,_that.isTyping);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String modelId,  String modelName,  List<ChatMessageModel> messages,  bool isTyping)?  $default,) {final _that = this;
switch (_that) {
case _ChatSessionModel() when $default != null:
return $default(_that.modelId,_that.modelName,_that.messages,_that.isTyping);case _:
  return null;

}
}

}

/// @nodoc


class _ChatSessionModel implements ChatSessionModel {
  const _ChatSessionModel({required this.modelId, required this.modelName, required final  List<ChatMessageModel> messages, this.isTyping = false}): _messages = messages;
  

@override final  String modelId;
@override final  String modelName;
 final  List<ChatMessageModel> _messages;
@override List<ChatMessageModel> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

@override@JsonKey() final  bool isTyping;

/// Create a copy of ChatSessionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatSessionModelCopyWith<_ChatSessionModel> get copyWith => __$ChatSessionModelCopyWithImpl<_ChatSessionModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatSessionModel&&(identical(other.modelId, modelId) || other.modelId == modelId)&&(identical(other.modelName, modelName) || other.modelName == modelName)&&const DeepCollectionEquality().equals(other._messages, _messages)&&(identical(other.isTyping, isTyping) || other.isTyping == isTyping));
}


@override
int get hashCode => Object.hash(runtimeType,modelId,modelName,const DeepCollectionEquality().hash(_messages),isTyping);

@override
String toString() {
  return 'ChatSessionModel(modelId: $modelId, modelName: $modelName, messages: $messages, isTyping: $isTyping)';
}


}

/// @nodoc
abstract mixin class _$ChatSessionModelCopyWith<$Res> implements $ChatSessionModelCopyWith<$Res> {
  factory _$ChatSessionModelCopyWith(_ChatSessionModel value, $Res Function(_ChatSessionModel) _then) = __$ChatSessionModelCopyWithImpl;
@override @useResult
$Res call({
 String modelId, String modelName, List<ChatMessageModel> messages, bool isTyping
});




}
/// @nodoc
class __$ChatSessionModelCopyWithImpl<$Res>
    implements _$ChatSessionModelCopyWith<$Res> {
  __$ChatSessionModelCopyWithImpl(this._self, this._then);

  final _ChatSessionModel _self;
  final $Res Function(_ChatSessionModel) _then;

/// Create a copy of ChatSessionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? modelId = null,Object? modelName = null,Object? messages = null,Object? isTyping = null,}) {
  return _then(_ChatSessionModel(
modelId: null == modelId ? _self.modelId : modelId // ignore: cast_nullable_to_non_nullable
as String,modelName: null == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<ChatMessageModel>,isTyping: null == isTyping ? _self.isTyping : isTyping // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
