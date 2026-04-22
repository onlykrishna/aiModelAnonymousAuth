// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_model_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AiModelEntity _$AiModelEntityFromJson(Map<String, dynamic> json) =>
    AiModelEntity(
      id: json['id'] as String,
      name: json['name'] as String,
      company: json['company'] as String,
      category: json['category'] as String,
      tagline: json['tagline'] as String,
      description: json['description'] as String,
      logoUrl: json['logoUrl'] as String,
      accentColorHex: json['accentColorHex'] as String,
      pros: (json['pros'] as List<dynamic>).map((e) => e as String).toList(),
      cons: (json['cons'] as List<dynamic>).map((e) => e as String).toList(),
      useCases: (json['useCases'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      howItWorks: json['howItWorks'] as String,
      implementationGuide: json['implementationGuide'] as String,
      apiEndpoint: json['apiEndpoint'] as String,
      pricing: json['pricing'] as String,
      releaseDate: json['releaseDate'] as String,
      isPopular: json['isPopular'] as bool,
      playgroundUrl: json['playgroundUrl'] as String? ?? '',
      documentationUrl: json['documentationUrl'] as String? ?? '',
    );

Map<String, dynamic> _$AiModelEntityToJson(AiModelEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'company': instance.company,
      'category': instance.category,
      'tagline': instance.tagline,
      'description': instance.description,
      'logoUrl': instance.logoUrl,
      'accentColorHex': instance.accentColorHex,
      'pros': instance.pros,
      'cons': instance.cons,
      'useCases': instance.useCases,
      'howItWorks': instance.howItWorks,
      'implementationGuide': instance.implementationGuide,
      'apiEndpoint': instance.apiEndpoint,
      'pricing': instance.pricing,
      'releaseDate': instance.releaseDate,
      'isPopular': instance.isPopular,
      'playgroundUrl': instance.playgroundUrl,
      'documentationUrl': instance.documentationUrl,
    };
