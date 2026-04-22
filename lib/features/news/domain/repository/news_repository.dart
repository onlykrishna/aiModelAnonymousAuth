import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/features/news/domain/model/news_article_model.dart';

abstract interface class NewsRepository {
  ResultFuture<List<NewsArticleModel>> fetchAiNews({String? query});
}
