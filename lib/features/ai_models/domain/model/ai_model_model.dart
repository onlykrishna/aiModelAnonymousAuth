import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_model_model.freezed.dart';

@freezed
class AiModelModel with _$AiModelModel {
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
  }) = _AiModelModel;
}

