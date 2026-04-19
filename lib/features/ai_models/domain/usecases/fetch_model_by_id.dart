import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';

import '../model/ai_model_model.dart';
import '../repository/ai_model_repository.dart';

class FetchModelByIdParams {
  final String id;
  const FetchModelByIdParams({required this.id});
}

class FetchModelById implements UseCase<AiModelModel, FetchModelByIdParams> {
  final AiModelRepository aiModelRepository;
  const FetchModelById({required this.aiModelRepository});

  @override
  ResultFuture<AiModelModel> call(FetchModelByIdParams params) async {
    return await aiModelRepository.fetchModelById(params.id);
  }
}

