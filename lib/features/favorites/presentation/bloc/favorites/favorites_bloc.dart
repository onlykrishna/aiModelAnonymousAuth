import 'package:ai_explorer/core/utils/app_logger.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/fetch_favorites.dart';
import '../../../domain/usecases/toggle_favorite.dart';

part 'favorites_event.dart';
part 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final FetchFavorites fetchFavorites;
  final ToggleFavorite toggleFavorite;

  FavoritesBloc({
    required this.fetchFavorites,
    required this.toggleFavorite,
  }) : super(FavoritesInitial()) {
    on<LoadFavoritesEvent>(_onLoadFavorites);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
  }

  Future<void> _onLoadFavorites(
    LoadFavoritesEvent event,
    Emitter<FavoritesState> emit,
  ) async {
    emit(FavoritesLoadingState());
    final result = await fetchFavorites(FetchFavoritesParams(userId: event.userId));
    result.fold(
      (failure) => emit(FavoritesErrorState(failure.message)),
      (ids) => emit(FavoritesLoadedState(ids)),
    );
  }

  Future<void> _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<FavoritesState> emit,
  ) async {
    // Optimistic update — change UI immediately
    final currentIds = state is FavoritesLoadedState
        ? List<String>.from((state as FavoritesLoadedState).favoriteIds)
        : state is FavoritesToggleSuccessState
            ? List<String>.from((state as FavoritesToggleSuccessState).updatedIds)
            : <String>[];

    final alreadyFav = currentIds.contains(event.modelId);
    if (alreadyFav) {
      currentIds.remove(event.modelId);
    } else {
      currentIds.add(event.modelId);
    }
    
    // Emit immediate update
    emit(FavoritesLoadedState(currentIds));

    // Confirm with repository
    final result = await toggleFavorite(
      ToggleFavoriteParams(userId: event.userId, modelId: event.modelId),
    );

    result.fold(
      (failure) {
        // Revert optimistic update on failure
        if (alreadyFav) {
          currentIds.add(event.modelId);
        } else {
          currentIds.remove(event.modelId);
        }
        emit(FavoritesLoadedState(currentIds));
        AppLogger.error('Toggle favorite failed: ${failure.message}');
      },
      (isNowFav) => emit(FavoritesToggleSuccessState(event.modelId, isNowFav, currentIds)),
    );
  }
}
