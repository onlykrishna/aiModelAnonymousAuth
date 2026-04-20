part of 'comparison_bloc.dart';

sealed class ComparisonEvent extends Equatable {
  const ComparisonEvent();

  @override
  List<Object?> get props => [];
}

class ToggleModelForComparisonEvent extends ComparisonEvent {
  final AiModelModel model;
  const ToggleModelForComparisonEvent(this.model);

  @override
  List<Object?> get props => [model];
}

class ClearComparisonEvent extends ComparisonEvent {}

class StartComparisonEvent extends ComparisonEvent {}
