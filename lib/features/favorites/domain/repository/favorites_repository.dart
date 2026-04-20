import 'package:ai_explorer/core/error_handling/typedef.dart';

abstract interface class FavoritesRepository {
  ResultFuture<List<String>> fetchFavoriteIds(String userId);
  ResultFuture<bool> toggleFavorite({required String userId, required String modelId});
  ResultFuture<bool> isFavorite({required String userId, required String modelId});
}
