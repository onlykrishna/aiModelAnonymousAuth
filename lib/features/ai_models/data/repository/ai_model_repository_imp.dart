import 'package:ai_explorer/core/error_handling/exceptions.dart';
import 'package:ai_explorer/core/error_handling/failure.dart';
import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/network_manager/network_service.dart';
import 'package:ai_explorer/core/utils/app_logger.dart';
import 'package:dartz/dartz.dart';

import '../../domain/model/ai_model_model.dart';
import '../../domain/repository/ai_model_repository.dart';
import '../data_source/ai_model_data_source.dart';
import '../data_source/ai_model_local_data_source.dart';

class AiModelRepositoryImp implements AiModelRepository {
  final AiModelDataSource aiModelDataSource;
  final AiModelLocalDataSource localDataSource;
  final NetworkService networkService;

  const AiModelRepositoryImp({
    required this.aiModelDataSource,
    required this.localDataSource,
    required this.networkService,
  });

  @override
  ResultFuture<List<AiModelModel>> fetchAllModels() async {
    try {
      if (await networkService.doWeHaveNetwork()) {
        final entityList = await aiModelDataSource.fetchAllModels();
        await localDataSource.cacheModels(entityList);
        final models = entityList.map((e) => AiModelModel.fromEntity(e)).toList();
        return right(models);
      } else {
        final cachedEntityList = await localDataSource.getCachedModels();
        final models = cachedEntityList.map((e) => AiModelModel.fromEntity(e)).toList();
        return right(models);
      }
    } on ServerException catch (e) {
      AppLogger.error('Server error fetching all models', error: e);
      return left(ServerFailure(message: e.message));
    } on CacheException catch (e) {
      AppLogger.error('Cache error fetching all models', error: e);
      return left(CacheFailure(message: e.message));
    } catch (error) {
      AppLogger.error('Network/Unknown error fetching all models', error: error);
      return left(
        NetworkFailure(
          message: 'Failed to fetch models: ${error.toString()}',
        ),
      );
    }
  }

  @override
  ResultFuture<AiModelModel> fetchModelById(String id) async {
    try {
      final cachedModel = await localDataSource.getCachedModelById(id);
      if (cachedModel != null) {
        return right(AiModelModel.fromEntity(cachedModel));
      }

      final entity = await aiModelDataSource.fetchModelById(id);
      await localDataSource.cacheModel(entity);
      return right(AiModelModel.fromEntity(entity));
    } on ServerException catch (e) {
      AppLogger.error('Server error fetching model by id: $id', error: e);
      return left(ServerFailure(message: e.message));
    } on CacheException catch (e) {
      AppLogger.error('Cache error fetching model by id: $id', error: e);
      return left(CacheFailure(message: e.message));
    } catch (error) {
      AppLogger.error('Network/Unknown error fetching model by id: $id', error: error);
      return left(
        NetworkFailure(
          message: 'Failed to fetch model: ${error.toString()}',
        ),
      );
    }
  }
}
