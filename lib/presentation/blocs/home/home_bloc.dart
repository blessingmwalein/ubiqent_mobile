import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/content_model.dart';
import '../../../data/repositories/content_repository_impl.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final ContentRepository contentRepository;

  HomeBloc({required this.contentRepository}) : super(HomeInitial()) {
    on<HomeLoadRequested>(_onHomeLoadRequested);
    on<HomeRefreshRequested>(_onHomeRefreshRequested);
  }

  Future<void> _onHomeLoadRequested(
    HomeLoadRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());

    try {
      // Load all home sections in parallel - matching web app
      final results = await Future.wait([
        contentRepository.getTrendingContent(), // 0 - Used for featured (top 5) and trending
        contentRepository.getNewReleases(), // 1
        contentRepository.getContentByType('movie'), // 2
        contentRepository.getContentByType('show'), // 3
        contentRepository.getContentByType('skit'), // 4
        contentRepository.getContentByType('afrimation'), // 5
        contentRepository.getContentByType('real_estate'), // 6
      ]);

      // Extract content from Either results, defaulting to empty list on failure
      final trendingContent = results[0].fold(
        (failure) {
          print('Trending failed: ${failure.message}');
          return <ContentModel>[];
        },
        (content) => content,
      );
      
      final newReleases = results[1].fold(
        (failure) {
          print('New releases failed: ${failure.message}');
          return <ContentModel>[];
        },
        (content) => content,
      );
      
      final movies = results[2].fold(
        (failure) {
          print('Movies failed: ${failure.message}');
          return <ContentModel>[];
        },
        (content) => content,
      );
      
      final shows = results[3].fold(
        (failure) {
          print('Shows failed: ${failure.message}');
          return <ContentModel>[];
        },
        (content) => content,
      );
      
      final skits = results[4].fold(
        (failure) {
          print('Skits failed: ${failure.message}');
          return <ContentModel>[];
        },
        (content) => content,
      );
      
      final afrimations = results[5].fold(
        (failure) {
          print('Afrimations failed: ${failure.message}');
          return <ContentModel>[];
        },
        (content) => content,
      );
      
      final realEstate = results[6].fold(
        (failure) {
          print('Real estate failed: ${failure.message}');
          return <ContentModel>[];
        },
        (content) => content,
      );

      // Use top 5 trending for featured/hero carousel
      final featured = trendingContent.take(5).toList();

      print('Home content loaded:');
      print('  Featured: ${featured.length}');
      print('  Trending: ${trendingContent.length}');
      print('  New Releases: ${newReleases.length}');
      print('  Movies: ${movies.length}');
      print('  Shows: ${shows.length}');
      print('  Skits: ${skits.length}');
      print('  Afrimations: ${afrimations.length}');
      print('  Real Estate: ${realEstate.length}');

      emit(HomeLoaded(
        featured: featured,
        trending: trendingContent,
        newReleases: newReleases,
        movies: movies,
        shows: shows,
        skits: skits,
        afrimations: afrimations,
        realEstate: realEstate,
      ));
    } catch (e) {
      print('Home load error: $e');
      emit(HomeError(message: 'Failed to load home content: ${e.toString()}'));
    }
  }

  Future<void> _onHomeRefreshRequested(
    HomeRefreshRequested event,
    Emitter<HomeState> emit,
  ) async {
    // Keep current state while refreshing
    if (state is HomeLoaded) {
      emit(HomeRefreshing(currentState: state as HomeLoaded));
    }

    add(HomeLoadRequested());
  }
}
