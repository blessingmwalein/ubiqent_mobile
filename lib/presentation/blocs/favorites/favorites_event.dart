import 'package:equatable/equatable.dart';

abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object?> get props => [];
}

class FavoritesLoadRequested extends FavoritesEvent {
  final int profileId;

  const FavoritesLoadRequested({required this.profileId});

  @override
  List<Object?> get props => [profileId];
}

class FavoriteToggleRequested extends FavoritesEvent {
  final int contentId;
  final int profileId;

  const FavoriteToggleRequested({
    required this.contentId,
    required this.profileId,
  });

  @override
  List<Object?> get props => [contentId, profileId];
}
