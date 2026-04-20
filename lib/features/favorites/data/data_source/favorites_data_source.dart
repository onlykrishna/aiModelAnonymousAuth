abstract interface class FavoritesDataSource {
  Future<List<String>> fetchFavoriteIds(String userId);
  Future<bool> toggleFavorite({required String userId, required String modelId});
  Future<bool> isFavorite({required String userId, required String modelId});
}
