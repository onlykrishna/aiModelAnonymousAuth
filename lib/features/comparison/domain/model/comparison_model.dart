import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../ai_models/domain/model/ai_model_model.dart';

part 'comparison_model.freezed.dart';

@freezed
abstract class ComparisonModel with _$ComparisonModel {
  const factory ComparisonModel({
    required List<AiModelModel> selectedModels,
  }) = _ComparisonModel;
}
