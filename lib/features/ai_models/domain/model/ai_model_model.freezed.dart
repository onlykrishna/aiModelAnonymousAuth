// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ai_model_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AiModelModel {

 String get id; String get name; String get company; String get category; String get tagline; String get description; String get logoUrl; String get accentColorHex; List<String> get pros; List<String> get cons; List<String> get useCases; String get howItWorks; String get implementationGuide; String get apiEndpoint; String get pricing; String get releaseDate; bool get isPopular; String get playgroundUrl; String get documentationUrl;
/// Create a copy of AiModelModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiModelModelCopyWith<AiModelModel> get copyWith => _$AiModelModelCopyWithImpl<AiModelModel>(this as AiModelModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiModelModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.company, company) || other.company == company)&&(identical(other.category, category) || other.category == category)&&(identical(other.tagline, tagline) || other.tagline == tagline)&&(identical(other.description, description) || other.description == description)&&(identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl)&&(identical(other.accentColorHex, accentColorHex) || other.accentColorHex == accentColorHex)&&const DeepCollectionEquality().equals(other.pros, pros)&&const DeepCollectionEquality().equals(other.cons, cons)&&const DeepCollectionEquality().equals(other.useCases, useCases)&&(identical(other.howItWorks, howItWorks) || other.howItWorks == howItWorks)&&(identical(other.implementationGuide, implementationGuide) || other.implementationGuide == implementationGuide)&&(identical(other.apiEndpoint, apiEndpoint) || other.apiEndpoint == apiEndpoint)&&(identical(other.pricing, pricing) || other.pricing == pricing)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.isPopular, isPopular) || other.isPopular == isPopular)&&(identical(other.playgroundUrl, playgroundUrl) || other.playgroundUrl == playgroundUrl)&&(identical(other.documentationUrl, documentationUrl) || other.documentationUrl == documentationUrl));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,name,company,category,tagline,description,logoUrl,accentColorHex,const DeepCollectionEquality().hash(pros),const DeepCollectionEquality().hash(cons),const DeepCollectionEquality().hash(useCases),howItWorks,implementationGuide,apiEndpoint,pricing,releaseDate,isPopular,playgroundUrl,documentationUrl]);

@override
String toString() {
  return 'AiModelModel(id: $id, name: $name, company: $company, category: $category, tagline: $tagline, description: $description, logoUrl: $logoUrl, accentColorHex: $accentColorHex, pros: $pros, cons: $cons, useCases: $useCases, howItWorks: $howItWorks, implementationGuide: $implementationGuide, apiEndpoint: $apiEndpoint, pricing: $pricing, releaseDate: $releaseDate, isPopular: $isPopular, playgroundUrl: $playgroundUrl, documentationUrl: $documentationUrl)';
}


}

/// @nodoc
abstract mixin class $AiModelModelCopyWith<$Res>  {
  factory $AiModelModelCopyWith(AiModelModel value, $Res Function(AiModelModel) _then) = _$AiModelModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String company, String category, String tagline, String description, String logoUrl, String accentColorHex, List<String> pros, List<String> cons, List<String> useCases, String howItWorks, String implementationGuide, String apiEndpoint, String pricing, String releaseDate, bool isPopular, String playgroundUrl, String documentationUrl
});




}
/// @nodoc
class _$AiModelModelCopyWithImpl<$Res>
    implements $AiModelModelCopyWith<$Res> {
  _$AiModelModelCopyWithImpl(this._self, this._then);

  final AiModelModel _self;
  final $Res Function(AiModelModel) _then;

/// Create a copy of AiModelModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? company = null,Object? category = null,Object? tagline = null,Object? description = null,Object? logoUrl = null,Object? accentColorHex = null,Object? pros = null,Object? cons = null,Object? useCases = null,Object? howItWorks = null,Object? implementationGuide = null,Object? apiEndpoint = null,Object? pricing = null,Object? releaseDate = null,Object? isPopular = null,Object? playgroundUrl = null,Object? documentationUrl = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,company: null == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,tagline: null == tagline ? _self.tagline : tagline // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,logoUrl: null == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String,accentColorHex: null == accentColorHex ? _self.accentColorHex : accentColorHex // ignore: cast_nullable_to_non_nullable
as String,pros: null == pros ? _self.pros : pros // ignore: cast_nullable_to_non_nullable
as List<String>,cons: null == cons ? _self.cons : cons // ignore: cast_nullable_to_non_nullable
as List<String>,useCases: null == useCases ? _self.useCases : useCases // ignore: cast_nullable_to_non_nullable
as List<String>,howItWorks: null == howItWorks ? _self.howItWorks : howItWorks // ignore: cast_nullable_to_non_nullable
as String,implementationGuide: null == implementationGuide ? _self.implementationGuide : implementationGuide // ignore: cast_nullable_to_non_nullable
as String,apiEndpoint: null == apiEndpoint ? _self.apiEndpoint : apiEndpoint // ignore: cast_nullable_to_non_nullable
as String,pricing: null == pricing ? _self.pricing : pricing // ignore: cast_nullable_to_non_nullable
as String,releaseDate: null == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String,isPopular: null == isPopular ? _self.isPopular : isPopular // ignore: cast_nullable_to_non_nullable
as bool,playgroundUrl: null == playgroundUrl ? _self.playgroundUrl : playgroundUrl // ignore: cast_nullable_to_non_nullable
as String,documentationUrl: null == documentationUrl ? _self.documentationUrl : documentationUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AiModelModel].
extension AiModelModelPatterns on AiModelModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AiModelModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AiModelModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AiModelModel value)  $default,){
final _that = this;
switch (_that) {
case _AiModelModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AiModelModel value)?  $default,){
final _that = this;
switch (_that) {
case _AiModelModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String company,  String category,  String tagline,  String description,  String logoUrl,  String accentColorHex,  List<String> pros,  List<String> cons,  List<String> useCases,  String howItWorks,  String implementationGuide,  String apiEndpoint,  String pricing,  String releaseDate,  bool isPopular,  String playgroundUrl,  String documentationUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AiModelModel() when $default != null:
return $default(_that.id,_that.name,_that.company,_that.category,_that.tagline,_that.description,_that.logoUrl,_that.accentColorHex,_that.pros,_that.cons,_that.useCases,_that.howItWorks,_that.implementationGuide,_that.apiEndpoint,_that.pricing,_that.releaseDate,_that.isPopular,_that.playgroundUrl,_that.documentationUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String company,  String category,  String tagline,  String description,  String logoUrl,  String accentColorHex,  List<String> pros,  List<String> cons,  List<String> useCases,  String howItWorks,  String implementationGuide,  String apiEndpoint,  String pricing,  String releaseDate,  bool isPopular,  String playgroundUrl,  String documentationUrl)  $default,) {final _that = this;
switch (_that) {
case _AiModelModel():
return $default(_that.id,_that.name,_that.company,_that.category,_that.tagline,_that.description,_that.logoUrl,_that.accentColorHex,_that.pros,_that.cons,_that.useCases,_that.howItWorks,_that.implementationGuide,_that.apiEndpoint,_that.pricing,_that.releaseDate,_that.isPopular,_that.playgroundUrl,_that.documentationUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String company,  String category,  String tagline,  String description,  String logoUrl,  String accentColorHex,  List<String> pros,  List<String> cons,  List<String> useCases,  String howItWorks,  String implementationGuide,  String apiEndpoint,  String pricing,  String releaseDate,  bool isPopular,  String playgroundUrl,  String documentationUrl)?  $default,) {final _that = this;
switch (_that) {
case _AiModelModel() when $default != null:
return $default(_that.id,_that.name,_that.company,_that.category,_that.tagline,_that.description,_that.logoUrl,_that.accentColorHex,_that.pros,_that.cons,_that.useCases,_that.howItWorks,_that.implementationGuide,_that.apiEndpoint,_that.pricing,_that.releaseDate,_that.isPopular,_that.playgroundUrl,_that.documentationUrl);case _:
  return null;

}
}

}

/// @nodoc


class _AiModelModel extends AiModelModel {
  const _AiModelModel({required this.id, required this.name, required this.company, required this.category, required this.tagline, required this.description, required this.logoUrl, required this.accentColorHex, required final  List<String> pros, required final  List<String> cons, required final  List<String> useCases, required this.howItWorks, required this.implementationGuide, required this.apiEndpoint, required this.pricing, required this.releaseDate, required this.isPopular, required this.playgroundUrl, required this.documentationUrl}): _pros = pros,_cons = cons,_useCases = useCases,super._();
  

@override final  String id;
@override final  String name;
@override final  String company;
@override final  String category;
@override final  String tagline;
@override final  String description;
@override final  String logoUrl;
@override final  String accentColorHex;
 final  List<String> _pros;
@override List<String> get pros {
  if (_pros is EqualUnmodifiableListView) return _pros;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pros);
}

 final  List<String> _cons;
@override List<String> get cons {
  if (_cons is EqualUnmodifiableListView) return _cons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cons);
}

 final  List<String> _useCases;
@override List<String> get useCases {
  if (_useCases is EqualUnmodifiableListView) return _useCases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_useCases);
}

@override final  String howItWorks;
@override final  String implementationGuide;
@override final  String apiEndpoint;
@override final  String pricing;
@override final  String releaseDate;
@override final  bool isPopular;
@override final  String playgroundUrl;
@override final  String documentationUrl;

/// Create a copy of AiModelModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AiModelModelCopyWith<_AiModelModel> get copyWith => __$AiModelModelCopyWithImpl<_AiModelModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AiModelModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.company, company) || other.company == company)&&(identical(other.category, category) || other.category == category)&&(identical(other.tagline, tagline) || other.tagline == tagline)&&(identical(other.description, description) || other.description == description)&&(identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl)&&(identical(other.accentColorHex, accentColorHex) || other.accentColorHex == accentColorHex)&&const DeepCollectionEquality().equals(other._pros, _pros)&&const DeepCollectionEquality().equals(other._cons, _cons)&&const DeepCollectionEquality().equals(other._useCases, _useCases)&&(identical(other.howItWorks, howItWorks) || other.howItWorks == howItWorks)&&(identical(other.implementationGuide, implementationGuide) || other.implementationGuide == implementationGuide)&&(identical(other.apiEndpoint, apiEndpoint) || other.apiEndpoint == apiEndpoint)&&(identical(other.pricing, pricing) || other.pricing == pricing)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.isPopular, isPopular) || other.isPopular == isPopular)&&(identical(other.playgroundUrl, playgroundUrl) || other.playgroundUrl == playgroundUrl)&&(identical(other.documentationUrl, documentationUrl) || other.documentationUrl == documentationUrl));
}


@override
int get hashCode => Object.hashAll([runtimeType,id,name,company,category,tagline,description,logoUrl,accentColorHex,const DeepCollectionEquality().hash(_pros),const DeepCollectionEquality().hash(_cons),const DeepCollectionEquality().hash(_useCases),howItWorks,implementationGuide,apiEndpoint,pricing,releaseDate,isPopular,playgroundUrl,documentationUrl]);

@override
String toString() {
  return 'AiModelModel(id: $id, name: $name, company: $company, category: $category, tagline: $tagline, description: $description, logoUrl: $logoUrl, accentColorHex: $accentColorHex, pros: $pros, cons: $cons, useCases: $useCases, howItWorks: $howItWorks, implementationGuide: $implementationGuide, apiEndpoint: $apiEndpoint, pricing: $pricing, releaseDate: $releaseDate, isPopular: $isPopular, playgroundUrl: $playgroundUrl, documentationUrl: $documentationUrl)';
}


}

/// @nodoc
abstract mixin class _$AiModelModelCopyWith<$Res> implements $AiModelModelCopyWith<$Res> {
  factory _$AiModelModelCopyWith(_AiModelModel value, $Res Function(_AiModelModel) _then) = __$AiModelModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String company, String category, String tagline, String description, String logoUrl, String accentColorHex, List<String> pros, List<String> cons, List<String> useCases, String howItWorks, String implementationGuide, String apiEndpoint, String pricing, String releaseDate, bool isPopular, String playgroundUrl, String documentationUrl
});




}
/// @nodoc
class __$AiModelModelCopyWithImpl<$Res>
    implements _$AiModelModelCopyWith<$Res> {
  __$AiModelModelCopyWithImpl(this._self, this._then);

  final _AiModelModel _self;
  final $Res Function(_AiModelModel) _then;

/// Create a copy of AiModelModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? company = null,Object? category = null,Object? tagline = null,Object? description = null,Object? logoUrl = null,Object? accentColorHex = null,Object? pros = null,Object? cons = null,Object? useCases = null,Object? howItWorks = null,Object? implementationGuide = null,Object? apiEndpoint = null,Object? pricing = null,Object? releaseDate = null,Object? isPopular = null,Object? playgroundUrl = null,Object? documentationUrl = null,}) {
  return _then(_AiModelModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,company: null == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,tagline: null == tagline ? _self.tagline : tagline // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,logoUrl: null == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String,accentColorHex: null == accentColorHex ? _self.accentColorHex : accentColorHex // ignore: cast_nullable_to_non_nullable
as String,pros: null == pros ? _self._pros : pros // ignore: cast_nullable_to_non_nullable
as List<String>,cons: null == cons ? _self._cons : cons // ignore: cast_nullable_to_non_nullable
as List<String>,useCases: null == useCases ? _self._useCases : useCases // ignore: cast_nullable_to_non_nullable
as List<String>,howItWorks: null == howItWorks ? _self.howItWorks : howItWorks // ignore: cast_nullable_to_non_nullable
as String,implementationGuide: null == implementationGuide ? _self.implementationGuide : implementationGuide // ignore: cast_nullable_to_non_nullable
as String,apiEndpoint: null == apiEndpoint ? _self.apiEndpoint : apiEndpoint // ignore: cast_nullable_to_non_nullable
as String,pricing: null == pricing ? _self.pricing : pricing // ignore: cast_nullable_to_non_nullable
as String,releaseDate: null == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String,isPopular: null == isPopular ? _self.isPopular : isPopular // ignore: cast_nullable_to_non_nullable
as bool,playgroundUrl: null == playgroundUrl ? _self.playgroundUrl : playgroundUrl // ignore: cast_nullable_to_non_nullable
as String,documentationUrl: null == documentationUrl ? _self.documentationUrl : documentationUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
