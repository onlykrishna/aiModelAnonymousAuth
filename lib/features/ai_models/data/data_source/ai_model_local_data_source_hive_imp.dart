import 'package:hive/hive.dart';

import '../../../../core/error_handling/exceptions.dart';
import '../entity/ai_model_entity.dart';
import 'ai_model_local_data_source.dart';

class AiModelLocalDataSourceHiveImp implements AiModelLocalDataSource {
  static const String _boxName = 'ai_models_box';

  Future<Box<AiModelEntity>> _getBox() async {
    if (Hive.isBoxOpen(_boxName)) {
      return Hive.box<AiModelEntity>(_boxName);
    }
    return await Hive.openBox<AiModelEntity>(_boxName);
  }

  @override
  Future<List<AiModelEntity>> getCachedModels() async {
    try {
      final box = await _getBox();
      final models = box.values.toList();
      if (models.isEmpty) {
        throw const CacheException(message: 'No cached models found');
      }
      return models;
    } catch (e) {
      if (e is CacheException) rethrow;
      throw CacheException(message: e.toString());
    }
  }

  @override
  Future<void> cacheModels(List<AiModelEntity> models) async {
    try {
      final box = await _getBox();
      await box.clear();
      final Map<String, AiModelEntity> items = {
        for (var model in models) model.id: model
      };
      await box.putAll(items);
    } catch (e) {
      throw CacheException(message: e.toString());
    }
  }

  @override
  Future<AiModelEntity?> getCachedModelById(String id) async {
    try {
      final box = await _getBox();
      return box.get(id);
    } catch (e) {
      throw CacheException(message: e.toString());
    }
  }

  @override
  Future<void> cacheModel(AiModelEntity model) async {
    try {
      final box = await _getBox();
      await box.put(model.id, model);
    } catch (e) {
      throw CacheException(message: e.toString());
    }
  }

  @override
  Future<void> clearCache() async {
    try {
      final box = await _getBox();
      await box.clear();
    } catch (e) {
      throw CacheException(message: e.toString());
    }
  }
}
