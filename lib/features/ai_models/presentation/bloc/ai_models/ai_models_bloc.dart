import 'package:ai_explorer/features/ai_models/domain/model/ai_model_model.dart';
import 'package:ai_explorer/features/ai_models/domain/usecases/fetch_all_models.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'ai_models_event.dart';
part 'ai_models_state.dart';

class AiModelsBloc extends Bloc<AiModelsEvent, AiModelsState> {
  final FetchAllModels fetchAllModels;

  AiModelsBloc({required this.fetchAllModels}) : super(AiModelsInitial()) {
    on<FetchAllModelsEvent>(_onFetchAll);
    on<FilterModelsByCategoryEvent>(_onFilterByCategory);
    on<SearchModelsEvent>(_onSearch);
  }

  List<AiModelModel> _cache = const [];
  String? _activeCategory;
  String _query = '';

  Future<void> _onFetchAll(
    FetchAllModelsEvent event,
    Emitter<AiModelsState> emit,
  ) async {
    emit(AiModelsLoadingState());
    final result = await fetchAllModels(const FetchAllModelsParams());
    result.fold(
      (failure) => emit(AiModelsErrorState(failure.message)),
      (models) {
        if (models.isEmpty) {
          emit(AiModelsEmptyState());
          return;
        }
        _cache = models;
        final filtered = _applyFilters(models);
        emit(AiModelsLoadedState(models, filtered, _activeCategory));
      },
    );
  }

  void _onFilterByCategory(
    FilterModelsByCategoryEvent event,
    Emitter<AiModelsState> emit,
  ) {
    _activeCategory = event.category;
    final filtered = _applyFilters(_cache);
    if (_cache.isEmpty) return;
    emit(AiModelsLoadedState(_cache, filtered, _activeCategory));
  }

  void _onSearch(
    SearchModelsEvent event,
    Emitter<AiModelsState> emit,
  ) {
    _query = event.query;
    final filtered = _applyFilters(_cache);
    if (_cache.isEmpty) return;
    emit(AiModelsLoadedState(_cache, filtered, _activeCategory));
  }

  List<AiModelModel> _applyFilters(List<AiModelModel> input) {
    Iterable<AiModelModel> out = input;
    if (_activeCategory != null && _activeCategory!.trim().isNotEmpty) {
      out = out.where((m) => m.category == _activeCategory);
    }
    final q = _query.trim().toLowerCase();
    if (q.isNotEmpty) {
      out = out.where((m) {
        return m.name.toLowerCase().contains(q) ||
            m.company.toLowerCase().contains(q) ||
            m.category.toLowerCase().contains(q);
      });
    }
    final list = out.toList();
    list.sort((a, b) {
      if (a.isPopular != b.isPopular) return a.isPopular ? -1 : 1;
      return a.name.compareTo(b.name);
    });
    return list;
  }
}

