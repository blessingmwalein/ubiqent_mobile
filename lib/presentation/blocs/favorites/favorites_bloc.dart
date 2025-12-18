import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/favorites_repository_impl.dart';
import 'favorites_event.dart';
import 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final FavoritesRepository favoritesRepository;

  FavoritesBloc({required this.favoritesRepository}) : super(FavoritesInitial()) {
    on<FavoritesLoadRequested>(_onFavoritesLoadRequested);
    on<FavoriteToggleRequested>(_onFavoriteToggleRequested);
  }

  Future<void> _onFavoritesLoadRequested(
    FavoritesLoadRequested event,
    Emitter<FavoritesState> emit,
  ) async {
    emit(FavoritesLoading());

    final result = await favoritesRepository.getFavorites(event.profileId);
    result.fold(
      (failure) => emit(FavoritesError(message: failure.message)),
      (favorites) => emit(FavoritesLoaded(favorites: favorites)),
    );
  }

  Future<void> _onFavoriteToggleRequested(
    FavoriteToggleRequested event,
    Emitter<FavoritesState> emit,
  ) async {
    // Keep current state while toggling
    final currentState = state;
    
    final result = await favoritesRepository.toggleFavorite(
      event.contentId,
      event.profileId,
    );
    
    result.fold(
      (failure) => emit(FavoritesError(message: failure.message)),
      (data) {
        emit(FavoriteToggled(
          contentId: event.contentId,
          isFavorited: data['is_favorited'] as bool,
          message: data['message'] as String,
        ));
        
        // Reload favorites if we were showing the list
        if (currentState is FavoritesLoaded) {
          add(FavoritesLoadRequested(profileId: event.profileId));
        }
      },
    );
  }
}
