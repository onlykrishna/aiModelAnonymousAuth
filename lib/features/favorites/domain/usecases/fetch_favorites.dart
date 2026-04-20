import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';
import '../repository/favorites_repository.dart';

class FetchFavoritesParams {
  final String userId;
  const FetchFavoritesParams({required this.userId});
}

class FetchFavorites implements UseCase<List<String>, FetchFavoritesParams> {
  final FavoritesRepository favoritesRepository;
  const FetchFavorites({required this.favoritesRepository});

  @override
  ResultFuture<List<String>> call(FetchFavoritesParams params) async {
    return await favoritesRepository.fetchFavoriteIds(params.userId);
  }
}
