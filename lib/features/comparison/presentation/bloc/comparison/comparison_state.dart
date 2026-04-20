part of 'comparison_bloc.dart';

sealed class ComparisonState extends Equatable {
  const ComparisonState();
  
  @override
  List<Object?> get props => [];
}

class ComparisonInitial extends ComparisonState {}

class ComparisonSelectionState extends ComparisonState {
  final List<AiModelModel> selectedModels;
  final bool canCompare;

  const ComparisonSelectionState({
    required this.selectedModels,
    required this.canCompare,
  });

  @override
  List<Object?> get props => [selectedModels, canCompare];
}

class ComparisonReadyState extends ComparisonState {
  final List<AiModelModel> models;
  const ComparisonReadyState(this.models);

  @override
  List<Object?> get props => [models];
}
