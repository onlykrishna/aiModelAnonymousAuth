import 'package:ai_explorer/core/error_handling/typedef.dart';

import '../model/ai_model_model.dart';

abstract interface class AiModelRepository {
  ResultFuture<List<AiModelModel>> fetchAllModels();
  ResultFuture<AiModelModel> fetchModelById(String id);
}

