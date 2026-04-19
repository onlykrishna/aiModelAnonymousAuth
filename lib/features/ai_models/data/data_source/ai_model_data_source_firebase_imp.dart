import 'package:ai_explorer/core/error_handling/exceptions.dart';
import 'package:firebase_database/firebase_database.dart';

import '../entity/ai_model_entity.dart';
import 'ai_model_data_source.dart';

class AiModelDataSourceFirebaseImp implements AiModelDataSource {
  final FirebaseDatabase firebaseDatabase;
  const AiModelDataSourceFirebaseImp({required this.firebaseDatabase});

  DatabaseReference get _ref => firebaseDatabase.ref('ai_models');

  @override
  Future<List<AiModelEntity>> fetchAllModels() async {
    try {
      final snapshot = await _ref.get();
      if (!snapshot.exists) {
        throw const ServerException(message: 'No data found');
      }
      final map = Map<String, dynamic>.from(snapshot.value as Map);
      return map.entries.map((e) {
        final data = Map<String, dynamic>.from(e.value as Map);
        data['id'] = e.key;
        return AiModelEntity.fromJson(data);
      }).toList();
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<AiModelEntity> fetchModelById(String id) async {
    try {
      final snapshot = await firebaseDatabase.ref('ai_models/$id').get();
      if (!snapshot.exists) {
        throw const ServerException(message: 'Model not found');
      }
      final data = Map<String, dynamic>.from(snapshot.value as Map);
      data['id'] = id;
      return AiModelEntity.fromJson(data);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}

