import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';
import '../repository/favorites_repository.dart';

class ToggleFavoriteParams {
  final String userId;
  final String modelId;
  const ToggleFavoriteParams({required this.userId, required this.modelId});
}

class ToggleFavorite implements UseCase<bool, ToggleFavoriteParams> {
  final FavoritesRepository favoritesRepository;
  const ToggleFavorite({required this.favoritesRepository});

  @override
  ResultFuture<bool> call(ToggleFavoriteParams params) async {
    return await favoritesRepository.toggleFavorite(
      userId: params.userId,
      modelId: params.modelId,
    );
  }
}
