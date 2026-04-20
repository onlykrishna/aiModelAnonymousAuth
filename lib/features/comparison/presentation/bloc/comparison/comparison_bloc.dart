import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../ai_models/domain/model/ai_model_model.dart';

part 'comparison_event.dart';
part 'comparison_state.dart';

class ComparisonBloc extends Bloc<ComparisonEvent, ComparisonState> {
  List<AiModelModel> _selected = [];

  ComparisonBloc() : super(ComparisonInitial()) {
    on<ToggleModelForComparisonEvent>(_onToggleModel);
    on<ClearComparisonEvent>(_onClear);
    on<StartComparisonEvent>(_onStart);
  }

  void _onToggleModel(
    ToggleModelForComparisonEvent event,
    Emitter<ComparisonState> emit,
  ) {
    final updated = List<AiModelModel>.from(_selected);
    if (updated.any((m) => m.id == event.model.id)) {
      updated.removeWhere((m) => m.id == event.model.id);
    } else if (updated.length < 3) {
      updated.add(event.model);
    }
    _selected = updated;
    emit(ComparisonSelectionState(
      selectedModels: updated,
      canCompare: updated.length >= 2,
    ));
  }

  void _onClear(
    ClearComparisonEvent event,
    Emitter<ComparisonState> emit,
  ) {
    _selected = [];
    emit(ComparisonInitial());
  }

  void _onStart(
    StartComparisonEvent event,
    Emitter<ComparisonState> emit,
  ) {
    if (_selected.length >= 2) {
      emit(ComparisonReadyState(List<AiModelModel>.from(_selected)));
    }
  }
}
