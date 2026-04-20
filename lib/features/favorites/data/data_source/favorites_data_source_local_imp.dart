import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'favorites_data_source.dart';

class FavoritesDataSourceLocalImp implements FavoritesDataSource {
  static const _keyPrefix = 'favorites_';

  @override
  Future<List<String>> fetchFavoriteIds(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('$_keyPrefix$userId');
    if (raw == null) return [];
    try {
      return List<String>.from(jsonDecode(raw));
    } catch (_) {
      return [];
    }
  }

  @override
  Future<bool> isFavorite({required String userId, required String modelId}) async {
    final ids = await fetchFavoriteIds(userId);
    return ids.contains(modelId);
  }

  @override
  Future<bool> toggleFavorite({required String userId, required String modelId}) async {
    final prefs = await SharedPreferences.getInstance();
    final ids = await fetchFavoriteIds(userId);
    bool isNowFavorite;
    if (ids.contains(modelId)) {
      ids.remove(modelId);
      isNowFavorite = false;
    } else {
      ids.add(modelId);
      isNowFavorite = true;
    }
    await prefs.setString('$_keyPrefix$userId', jsonEncode(ids));
    return isNowFavorite;
  }
}
