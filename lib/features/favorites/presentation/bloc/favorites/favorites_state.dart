part of 'favorites_bloc.dart';

sealed class FavoritesState extends Equatable {
  const FavoritesState();

  @override
  List<Object?> get props => [];
}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoadingState extends FavoritesState {}

class FavoritesLoadedState extends FavoritesState {
  final List<String> favoriteIds;
  const FavoritesLoadedState(this.favoriteIds);

  @override
  List<Object?> get props => [favoriteIds];
}

class FavoritesToggleSuccessState extends FavoritesState {
  final String modelId;
  final bool isFavorite;
  final List<String> updatedIds;
  const FavoritesToggleSuccessState(
      this.modelId, this.isFavorite, this.updatedIds);

  @override
  List<Object?> get props => [modelId, isFavorite, updatedIds];
}

class FavoritesErrorState extends FavoritesState {
  final String message;
  const FavoritesErrorState(this.message);

  @override
  List<Object?> get props => [message];
}
