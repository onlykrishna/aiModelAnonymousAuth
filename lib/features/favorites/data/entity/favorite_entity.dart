import 'package:json_annotation/json_annotation.dart';

part 'favorite_entity.g.dart';

@JsonSerializable()
class FavoriteEntity {
  final String? modelId;
  final String? userId;
  final int? savedAt;

  const FavoriteEntity({this.modelId, this.userId, this.savedAt});

  factory FavoriteEntity.fromJson(Map<String, dynamic> json) =>
      _$FavoriteEntityFromJson(json);

  Map<String, dynamic> toJson() => _$FavoriteEntityToJson(this);
}
