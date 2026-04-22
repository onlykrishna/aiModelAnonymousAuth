// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'news_article_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewsArticleModel {

 String get title; String get description; String get url; String? get urlToImage; String get publishedAt; String get sourceName;
/// Create a copy of NewsArticleModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewsArticleModelCopyWith<NewsArticleModel> get copyWith => _$NewsArticleModelCopyWithImpl<NewsArticleModel>(this as NewsArticleModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsArticleModel&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.url, url) || other.url == url)&&(identical(other.urlToImage, urlToImage) || other.urlToImage == urlToImage)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName));
}


@override
int get hashCode => Object.hash(runtimeType,title,description,url,urlToImage,publishedAt,sourceName);

@override
String toString() {
  return 'NewsArticleModel(title: $title, description: $description, url: $url, urlToImage: $urlToImage, publishedAt: $publishedAt, sourceName: $sourceName)';
}


}

/// @nodoc
abstract mixin class $NewsArticleModelCopyWith<$Res>  {
  factory $NewsArticleModelCopyWith(NewsArticleModel value, $Res Function(NewsArticleModel) _then) = _$NewsArticleModelCopyWithImpl;
@useResult
$Res call({
 String title, String description, String url, String? urlToImage, String publishedAt, String sourceName
});




}
/// @nodoc
class _$NewsArticleModelCopyWithImpl<$Res>
    implements $NewsArticleModelCopyWith<$Res> {
  _$NewsArticleModelCopyWithImpl(this._self, this._then);

  final NewsArticleModel _self;
  final $Res Function(NewsArticleModel) _then;

/// Create a copy of NewsArticleModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? description = null,Object? url = null,Object? urlToImage = freezed,Object? publishedAt = null,Object? sourceName = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,urlToImage: freezed == urlToImage ? _self.urlToImage : urlToImage // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NewsArticleModel].
extension NewsArticleModelPatterns on NewsArticleModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewsArticleModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewsArticleModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewsArticleModel value)  $default,){
final _that = this;
switch (_that) {
case _NewsArticleModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewsArticleModel value)?  $default,){
final _that = this;
switch (_that) {
case _NewsArticleModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String description,  String url,  String? urlToImage,  String publishedAt,  String sourceName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewsArticleModel() when $default != null:
return $default(_that.title,_that.description,_that.url,_that.urlToImage,_that.publishedAt,_that.sourceName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String description,  String url,  String? urlToImage,  String publishedAt,  String sourceName)  $default,) {final _that = this;
switch (_that) {
case _NewsArticleModel():
return $default(_that.title,_that.description,_that.url,_that.urlToImage,_that.publishedAt,_that.sourceName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String description,  String url,  String? urlToImage,  String publishedAt,  String sourceName)?  $default,) {final _that = this;
switch (_that) {
case _NewsArticleModel() when $default != null:
return $default(_that.title,_that.description,_that.url,_that.urlToImage,_that.publishedAt,_that.sourceName);case _:
  return null;

}
}

}

/// @nodoc


class _NewsArticleModel implements NewsArticleModel {
  const _NewsArticleModel({required this.title, required this.description, required this.url, required this.urlToImage, required this.publishedAt, required this.sourceName});
  

@override final  String title;
@override final  String description;
@override final  String url;
@override final  String? urlToImage;
@override final  String publishedAt;
@override final  String sourceName;

/// Create a copy of NewsArticleModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewsArticleModelCopyWith<_NewsArticleModel> get copyWith => __$NewsArticleModelCopyWithImpl<_NewsArticleModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewsArticleModel&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.url, url) || other.url == url)&&(identical(other.urlToImage, urlToImage) || other.urlToImage == urlToImage)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName));
}


@override
int get hashCode => Object.hash(runtimeType,title,description,url,urlToImage,publishedAt,sourceName);

@override
String toString() {
  return 'NewsArticleModel(title: $title, description: $description, url: $url, urlToImage: $urlToImage, publishedAt: $publishedAt, sourceName: $sourceName)';
}


}

/// @nodoc
abstract mixin class _$NewsArticleModelCopyWith<$Res> implements $NewsArticleModelCopyWith<$Res> {
  factory _$NewsArticleModelCopyWith(_NewsArticleModel value, $Res Function(_NewsArticleModel) _then) = __$NewsArticleModelCopyWithImpl;
@override @useResult
$Res call({
 String title, String description, String url, String? urlToImage, String publishedAt, String sourceName
});




}
/// @nodoc
class __$NewsArticleModelCopyWithImpl<$Res>
    implements _$NewsArticleModelCopyWith<$Res> {
  __$NewsArticleModelCopyWithImpl(this._self, this._then);

  final _NewsArticleModel _self;
  final $Res Function(_NewsArticleModel) _then;

/// Create a copy of NewsArticleModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? description = null,Object? url = null,Object? urlToImage = freezed,Object? publishedAt = null,Object? sourceName = null,}) {
  return _then(_NewsArticleModel(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,urlToImage: freezed == urlToImage ? _self.urlToImage : urlToImage // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
