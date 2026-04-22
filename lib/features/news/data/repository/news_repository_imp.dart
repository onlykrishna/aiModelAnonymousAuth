import 'package:ai_explorer/core/error_handling/failure.dart';
import 'package:ai_explorer/core/error_handling/typedef.dart';
import 'package:ai_explorer/features/news/data/data_source/news_data_source.dart';
import 'package:ai_explorer/features/news/domain/model/news_article_model.dart';
import 'package:ai_explorer/features/news/domain/repository/news_repository.dart';
import 'package:dartz/dartz.dart';

class NewsRepositoryImp implements NewsRepository {
  final NewsDataSource _dataSource;

  const NewsRepositoryImp(this._dataSource);

  @override
  ResultFuture<List<NewsArticleModel>> fetchAiNews({String? query}) async {
    try {
      final result = await _dataSource.fetchAiNews(query: query);
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
