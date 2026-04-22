import 'package:freezed_annotation/freezed_annotation.dart';

import '../../data/entity/ai_model_entity.dart';

part 'ai_model_model.freezed.dart';

@freezed
abstract class AiModelModel with _$AiModelModel {
  const AiModelModel._();

  const factory AiModelModel({
    required String id,
    required String name,
    required String company,
    required String category,
    required String tagline,
    required String description,
    required String logoUrl,
    required String accentColorHex,
    required List<String> pros,
    required List<String> cons,
    required List<String> useCases,
    required String howItWorks,
    required String implementationGuide,
    required String apiEndpoint,
    required String pricing,
    required String releaseDate,
    required bool isPopular,
    required String playgroundUrl,
    required String documentationUrl,
  }) = _AiModelModel;

  factory AiModelModel.fromEntity(AiModelEntity e) {
    return AiModelModel(
      id: e.id,
      name: e.name,
      company: e.company,
      category: e.category,
      tagline: e.tagline,
      description: e.description,
      logoUrl: e.logoUrl,
      accentColorHex: e.accentColorHex,
      pros: e.pros,
      cons: e.cons,
      useCases: e.useCases,
      howItWorks: e.howItWorks,
      implementationGuide: e.implementationGuide,
      apiEndpoint: e.apiEndpoint,
      pricing: e.pricing,
      releaseDate: e.releaseDate,
      isPopular: e.isPopular,
      playgroundUrl: e.playgroundUrl,
      documentationUrl: e.documentationUrl,
    );
  }

  AiModelEntity toEntity() {
    return AiModelEntity(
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
      playgroundUrl: playgroundUrl,
      documentationUrl: documentationUrl,
    );
  }
}
