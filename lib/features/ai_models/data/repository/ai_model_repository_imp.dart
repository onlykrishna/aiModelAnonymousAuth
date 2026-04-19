import 'package:ai_explorer/core/error_handling/exceptions.dart';
import 'package:ai_explorer/core/error_handling/failure.dart';
import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:dartz/dartz.dart';

import '../../domain/model/ai_model_model.dart';
import '../../domain/repository/ai_model_repository.dart';
import '../data_source/ai_model_data_source.dart';

class AiModelRepositoryImp implements AiModelRepository {
  final AiModelDataSource aiModelDataSource;
  const AiModelRepositoryImp({required this.aiModelDataSource});

  @override
  ResultFuture<List<AiModelModel>> fetchAllModels() async {
    try {
      final entityList = await aiModelDataSource.fetchAllModels();
      final models = entityList.map((e) => e.toModel()).toList();
      return right(models);
    } on ServerException catch (e) {
      return left(APIFailure(message: e.message, statusCode: 0));
    } catch (error) {
      return left(
        RemoteFailure(
          message: 'Failed to fetch models: ${error.toString()}',
          statusCode: error.hashCode,
        ),
      );
    }
  }

  @override
  ResultFuture<AiModelModel> fetchModelById(String id) async {
    try {
      final entity = await aiModelDataSource.fetchModelById(id);
      return right(entity.toModel());
    } on ServerException catch (e) {
      return left(APIFailure(message: e.message, statusCode: 0));
    } catch (error) {
      return left(
        RemoteFailure(
          message: 'Failed to fetch model: ${error.toString()}',
          statusCode: error.hashCode,
        ),
      );
    }
  }
}

