import 'package:firebase_database/firebase_database.dart';
import 'favorites_data_source.dart';

class FavoritesDataSourceFirebaseImp implements FavoritesDataSource {
  @override
  Future<List<String>> fetchFavoriteIds(String userId) async {
    final snapshot = await FirebaseDatabase.instance.ref('favorites/$userId').get();
    if (!snapshot.exists) return [];
    final map = Map<String, dynamic>.from(snapshot.value as Map);
    return map.keys.toList();
  }

  @override
  Future<bool> isFavorite({required String userId, required String modelId}) async {
    final snapshot =
        await FirebaseDatabase.instance.ref('favorites/$userId/$modelId').get();
    return snapshot.exists;
  }

  @override
  Future<bool> toggleFavorite({required String userId, required String modelId}) async {
    final ref = FirebaseDatabase.instance.ref('favorites/$userId/$modelId');
    final snapshot = await ref.get();
    if (snapshot.exists) {
      await ref.remove();
      return false; // removed
    } else {
      await ref.set({'savedAt': DateTime.now().millisecondsSinceEpoch});
      return true; // added
    }
  }
}
