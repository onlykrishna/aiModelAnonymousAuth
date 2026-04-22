import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/core/usecase/usecase.dart';
import 'package:ai_explorer/features/news/domain/model/news_article_model.dart';
import 'package:ai_explorer/features/news/domain/repository/news_repository.dart';

class FetchAiNews implements UseCase<List<NewsArticleModel>, String?> {
  final NewsRepository _repository;

  const FetchAiNews(this._repository);

  @override
  ResultFuture<List<NewsArticleModel>> call(String? params) async {
    return _repository.fetchAiNews(query: params);
  }
}
