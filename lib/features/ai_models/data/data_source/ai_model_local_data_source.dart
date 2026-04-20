import '../entity/ai_model_entity.dart';

abstract interface class AiModelLocalDataSource {
  Future<List<AiModelEntity>> getCachedModels();
  Future<void> cacheModels(List<AiModelEntity> models);
  Future<AiModelEntity?> getCachedModelById(String id);
  Future<void> cacheModel(AiModelEntity model);
  Future<void> clearCache();
}
