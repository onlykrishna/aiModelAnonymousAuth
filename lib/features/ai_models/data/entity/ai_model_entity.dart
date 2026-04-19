import 'package:json_annotation/json_annotation.dart';

import '../../domain/model/ai_model_model.dart';

part 'ai_model_entity.g.dart';

@JsonSerializable()
class AiModelEntity {
  final String id;
  final String name;
  final String company;
  final String category;
  final String tagline;
  final String description;
  final String logoUrl;
  final String accentColorHex;
  final List<String> pros;
  final List<String> cons;
  final List<String> useCases;
  final String howItWorks;
  final String implementationGuide;
  final String apiEndpoint;
  final String pricing;
  final String releaseDate;
  final bool isPopular;

  const AiModelEntity({
    required this.id,
    required this.name,
    required this.company,
    required this.category,
    required this.tagline,
    required this.description,
    required this.logoUrl,
    required this.accentColorHex,
    required this.pros,
    required this.cons,
    required this.useCases,
    required this.howItWorks,
    required this.implementationGuide,
    required this.apiEndpoint,
    required this.pricing,
    required this.releaseDate,
    required this.isPopular,
  });

  factory AiModelEntity.fromJson(Map<String, dynamic> json) =>
      _$AiModelEntityFromJson(json);

  Map<String, dynamic> toJson() => _$AiModelEntityToJson(this);

  AiModelModel toModel() {
    return AiModelModel(
      id: id,
      name: name,
      company: company,
      category: category,
      tagline: tagline,
      description: description,
      logoUrl: logoUrl,
      accentColorHex: accentColorHex,
      pros: pros,
      cons: cons,
      useCases: useCases,
      howItWorks: howItWorks,
      implementationGuide: implementationGuide,
      apiEndpoint: apiEndpoint,
      pricing: pricing,
      releaseDate: releaseDate,
      isPopular: isPopular,
    );
  }
}

