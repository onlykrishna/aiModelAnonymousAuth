import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorite_model.freezed.dart';

@freezed
abstract class FavoriteModel with _$FavoriteModel {
  const factory FavoriteModel({
    required String modelId,
    required String userId,
    required int savedAt, // epoch millis
  }) = _FavoriteModel;
}
