import 'package:freezed_annotation/freezed_annotation.dart';

part 'news_article_model.freezed.dart';

@freezed
abstract class NewsArticleModel with _$NewsArticleModel {
  const factory NewsArticleModel({
    required String title,
    required String description,
    required String url,
    required String? urlToImage,
    required String publishedAt,
    required String sourceName,
  }) = _NewsArticleModel;
}
