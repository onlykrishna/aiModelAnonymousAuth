// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoriteEntity _$FavoriteEntityFromJson(Map<String, dynamic> json) =>
    FavoriteEntity(
      modelId: json['modelId'] as String?,
      userId: json['userId'] as String?,
      savedAt: (json['savedAt'] as num?)?.toInt(),
    );

Map<String, dynamic> _$FavoriteEntityToJson(FavoriteEntity instance) =>
    <String, dynamic>{
      'modelId': instance.modelId,
      'userId': instance.userId,
      'savedAt': instance.savedAt,
    };
