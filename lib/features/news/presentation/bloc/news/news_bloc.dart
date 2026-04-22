import 'package:ai_explorer/features/news/domain/model/news_article_model.dart';
import 'package:ai_explorer/features/news/domain/usecases/fetch_ai_news.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

sealed class NewsEvent extends Equatable {
  const NewsEvent();
  @override
  List<Object?> get props => [];
}

class FetchNewsEvent extends NewsEvent {
  final String? query;
  const FetchNewsEvent({this.query});
  @override
  List<Object?> get props => [query];
}

sealed class NewsState extends Equatable {
  const NewsState();
  @override
  List<Object?> get props => [];
}

class NewsInitial extends NewsState {}

class NewsLoadingState extends NewsState {}

class NewsLoadedState extends NewsState {
  final List<NewsArticleModel> articles;
  const NewsLoadedState(this.articles);
  @override
  List<Object?> get props => [articles];
}

class NewsErrorState extends NewsState {
  final String message;
  const NewsErrorState(this.message);
  @override
  List<Object?> get props => [message];
}

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final FetchAiNews _fetchAiNews;

  NewsBloc({required FetchAiNews fetchAiNews})
      : _fetchAiNews = fetchAiNews,
        super(NewsInitial()) {
    on<FetchNewsEvent>(_onFetch);
  }

  Future<void> _onFetch(FetchNewsEvent event, Emitter<NewsState> emit) async {
    emit(NewsLoadingState());
    final result = await _fetchAiNews(event.query);
    result.fold(
      (failure) => emit(NewsErrorState(failure.message)),
      (articles) => emit(NewsLoadedState(articles)),
    );
  }
}
