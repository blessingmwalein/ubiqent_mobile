import 'package:equatable/equatable.dart';
import '../../../data/models/favorite_model.dart';

abstract class FavoritesState extends Equatable {
  const FavoritesState();

  @override
  List<Object?> get props => [];
}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoading extends FavoritesState {}

class FavoritesLoaded extends FavoritesState {
  final List<FavoriteModel> favorites;

  const FavoritesLoaded({required this.favorites});

  @override
  List<Object?> get props => [favorites];
}

class FavoriteToggled extends FavoritesState {
  final int contentId;
  final bool isFavorited;
  final String message;

  const FavoriteToggled({
    required this.contentId,
    required this.isFavorited,
    required this.message,
  });

  @override
  List<Object?> get props => [contentId, isFavorited, message];
}

class FavoritesError extends FavoritesState {
  final String message;

  const FavoritesError({required this.message});

  @override
  List<Object?> get props => [message];
}
