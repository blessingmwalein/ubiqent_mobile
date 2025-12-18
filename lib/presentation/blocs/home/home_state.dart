import 'package:equatable/equatable.dart';
import '../../../data/models/content_model.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeRefreshing extends HomeState {
  final HomeLoaded currentState;

  const HomeRefreshing({required this.currentState});

  @override
  List<Object?> get props => [currentState];
}

class HomeLoaded extends HomeState {
  final List<ContentModel> featured;
  final List<ContentModel> trending;
  final List<ContentModel> newReleases;
  final List<ContentModel> movies;
  final List<ContentModel> shows;
  final List<ContentModel> skits;
  final List<ContentModel> afrimations;
  final List<ContentModel> realEstate;

  const HomeLoaded({
    required this.featured,
    required this.trending,
    required this.newReleases,
    required this.movies,
    required this.shows,
    required this.skits,
    required this.afrimations,
    required this.realEstate,
  });

  @override
  List<Object?> get props => [
        featured,
        trending,
        newReleases,
        movies,
        shows,
        skits,
        afrimations,
        realEstate,
      ];
}

class HomeError extends HomeState {
  final String message;

  const HomeError({required this.message});

  @override
  List<Object?> get props => [message];
}
