part of 'model_detail_bloc.dart';

@immutable
sealed class ModelDetailState {}

final class ModelDetailInitial extends ModelDetailState {}

final class ModelDetailLoadingState extends ModelDetailState {}

final class ModelDetailLoadedState extends ModelDetailState {
  final AiModelModel model;
  ModelDetailLoadedState(this.model);
}

final class ModelDetailErrorState extends ModelDetailState {
  final String message;
  ModelDetailErrorState(this.message);
}

