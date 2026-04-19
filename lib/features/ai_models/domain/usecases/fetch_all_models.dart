import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';

import '../model/ai_model_model.dart';
import '../repository/ai_model_repository.dart';

class FetchAllModelsParams {
  const FetchAllModelsParams();
}

class FetchAllModels
    implements UseCase<List<AiModelModel>, FetchAllModelsParams> {
  final AiModelRepository aiModelRepository;
  const FetchAllModels({required this.aiModelRepository});

  @override
  ResultFuture<List<AiModelModel>> call(FetchAllModelsParams params) async {
    return await aiModelRepository.fetchAllModels();
  }
}

