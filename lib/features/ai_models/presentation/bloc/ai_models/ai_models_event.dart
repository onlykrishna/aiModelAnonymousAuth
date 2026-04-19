part of 'ai_models_bloc.dart';

@immutable
sealed class AiModelsEvent {}

final class FetchAllModelsEvent extends AiModelsEvent {}

final class FilterModelsByCategoryEvent extends AiModelsEvent {
  final String? category; // null = all
  FilterModelsByCategoryEvent(this.category);
}

final class SearchModelsEvent extends AiModelsEvent {
  final String query;
  SearchModelsEvent(this.query);
}

