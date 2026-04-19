import 'package:ai_explorer/features/ai_models/domain/model/ai_model_model.dart';
import 'package:ai_explorer/features/ai_models/domain/usecases/fetch_model_by_id.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'model_detail_event.dart';
part 'model_detail_state.dart';

class ModelDetailBloc extends Bloc<ModelDetailEvent, ModelDetailState> {
  final FetchModelById fetchModelById;

  ModelDetailBloc({required this.fetchModelById})
      : super(ModelDetailInitial()) {
    on<LoadModelDetailEvent>(_onLoad);
  }

  Future<void> _onLoad(
    LoadModelDetailEvent event,
    Emitter<ModelDetailState> emit,
  ) async {
    emit(ModelDetailLoadingState());
    final result = await fetchModelById(FetchModelByIdParams(id: event.modelId));
    result.fold(
      (failure) => emit(ModelDetailErrorState(failure.message)),
      (model) => emit(ModelDetailLoadedState(model)),
    );
  }
}

