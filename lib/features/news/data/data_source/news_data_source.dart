import 'package:ai_explorer/features/news/domain/model/news_article_model.dart';

abstract interface class NewsDataSource {
  Future<List<NewsArticleModel>> fetchAiNews({String? query});
}
