part of 'favorites_bloc.dart';

sealed class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object?> get props => [];
}

class LoadFavoritesEvent extends FavoritesEvent {
  final String userId;
  const LoadFavoritesEvent(this.userId);

  @override
  List<Object?> get props => [userId];
}

class ToggleFavoriteEvent extends FavoritesEvent {
  final String userId;
  final String modelId;
  const ToggleFavoriteEvent(this.userId, this.modelId);

  @override
  List<Object?> get props => [userId, modelId];
}
