part of 'model_detail_bloc.dart';

@immutable
sealed class ModelDetailEvent {}

final class LoadModelDetailEvent extends ModelDetailEvent {
  final String modelId;
  LoadModelDetailEvent(this.modelId);
}

