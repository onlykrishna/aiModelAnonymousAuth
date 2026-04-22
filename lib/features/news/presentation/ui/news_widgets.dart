import 'package:ai_explorer/core/utils/app_colors.dart';
import 'package:ai_explorer/core/utils/url_launcher_helper.dart';
import 'package:ai_explorer/features/news/domain/model/news_article_model.dart';
import 'package:ai_explorer/features/news/presentation/bloc/news/news_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:timeago/timeago.dart' as timeago;

class NewsSection extends StatelessWidget {
  final String? query;
  final String title;

  const NewsSection({super.key, this.query, this.title = 'AI News Feed'});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => context.read<NewsBloc>().add(FetchNewsEvent(query: query)),
                child: const Text('Refresh', style: TextStyle(color: AppColors.accentCyan, fontSize: 12)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 240,
          child: BlocBuilder<NewsBloc, NewsState>(
            builder: (context, state) {
              if (state is NewsLoadingState) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is NewsErrorState) {
                return Center(child: Text(state.message, style: const TextStyle(color: Colors.redAccent, fontSize: 12)));
              }
              if (state is NewsLoadedState) {
                if (state.articles.isEmpty) {
                  return const Center(child: Text('No news found.', style: TextStyle(color: AppColors.textSecondary)));
                }
                return ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: state.articles.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) => NewsArticleCard(article: state.articles[index]),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}

class NewsArticleCard extends StatelessWidget {
  final NewsArticleModel article;
  const NewsArticleCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => UrlLauncherHelper.launch(context, article.url),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 280,
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.06)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: article.urlToImage != null
                    ? Image.network(
                        article.urlToImage!,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _buildPlaceholder(),
                      )
                    : _buildPlaceholder(),
              ),
            ),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          article.sourceName,
                          style: const TextStyle(color: AppColors.accentCyan, fontSize: 10, fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        Text(
                          _formatTime(article.publishedAt),
                          style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 10),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      article.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      article.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      color: Colors.white.withOpacity(0.05),
      child: const Center(child: Icon(Icons.newspaper_rounded, color: Colors.white10, size: 40)),
    );
  }

  String _formatTime(String iso) {
    try {
      final dt = DateTime.parse(iso);
      return timeago.format(dt);
    } catch (_) {
      return '';
    }
  }
}
