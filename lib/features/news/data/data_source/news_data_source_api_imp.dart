import 'dart:convert';
import 'package:ai_explorer/core/error_handling/exceptions.dart';
import 'package:ai_explorer/core/utils/app_constants.dart';
import 'package:ai_explorer/features/news/data/data_source/news_data_source.dart';
import 'package:ai_explorer/features/news/domain/model/news_article_model.dart';
import 'package:http/http.dart' as http;

class NewsDataSourceApiImp implements NewsDataSource {
  static const _baseUrl = 'https://newsapi.org/v2/everything';

  @override
  Future<List<NewsArticleModel>> fetchAiNews({String? query}) async {
    // Refined query to target AI breakthroughs and avoid generic tech meta
    final q = query ?? 'AI "artificial intelligence" (model OR LLM OR "deep learning")';
    final url = '$_baseUrl?q=$q&sortBy=relevancy&language=en&apiKey=${AppConstants.newsApiKey}';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List articles = data['articles'];
        return articles.map((a) {
          return NewsArticleModel(
            title: a['title'] ?? '',
            description: a['description'] ?? '',
            url: a['url'] ?? '',
            urlToImage: a['urlToImage'],
            publishedAt: a['publishedAt'] ?? '',
            sourceName: a['source']?['name'] ?? 'Unknown',
          );
        }).toList();
      } else {
        throw ServerException(
          message: 'NewsAPI error: ${response.statusCode}',
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: e.toString());
    }
  }
}
