part of 'ai_models_bloc.dart';

@immutable
sealed class AiModelsState {}

final class AiModelsInitial extends AiModelsState {}

final class AiModelsLoadingState extends AiModelsState {}

final class AiModelsEmptyState extends AiModelsState {}

final class AiModelsLoadedState extends AiModelsState {
  final List<AiModelModel> models;
  final List<AiModelModel> filtered;
  final String? activeCategory;
  AiModelsLoadedState(this.models, this.filtered, this.activeCategory);
}

final class AiModelsErrorState extends AiModelsState {
  final String message;
  AiModelsErrorState(this.message);
}

