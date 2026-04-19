import '../entity/ai_model_entity.dart';

abstract interface class AiModelDataSource {
  Future<List<AiModelEntity>> fetchAllModels();
  Future<AiModelEntity> fetchModelById(String id);
}

