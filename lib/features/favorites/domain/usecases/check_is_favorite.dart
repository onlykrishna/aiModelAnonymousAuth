import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';
import '../repository/favorites_repository.dart';

class CheckIsFavoriteParams {
  final String userId;
  final String modelId;
  const CheckIsFavoriteParams({required this.userId, required this.modelId});
}

class CheckIsFavorite implements UseCase<bool, CheckIsFavoriteParams> {
  final FavoritesRepository favoritesRepository;
  const CheckIsFavorite({required this.favoritesRepository});

  @override
  ResultFuture<bool> call(CheckIsFavoriteParams params) async {
    return await favoritesRepository.isFavorite(
      userId: params.userId,
      modelId: params.modelId,
    );
  }
}
