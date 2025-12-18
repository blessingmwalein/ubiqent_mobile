import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../../data/models/content_model.dart';
import '../../../injection_container.dart';
import '../../blocs/favorites/favorites_bloc.dart';
import '../../blocs/favorites/favorites_event.dart';
import '../../blocs/home/home_bloc.dart';
import '../../blocs/home/home_event.dart';
import '../../blocs/home/home_state.dart';
import '../../blocs/playback/playback_bloc.dart';
import '../../blocs/profile/profile_bloc.dart';
import '../../blocs/profile/profile_state.dart';
import '../../widgets/content/content_row.dart';
import '../../widgets/content/hero_carousel.dart';
import '../../widgets/navigation/app_drawer.dart';
import '../../widgets/navigation/bottom_nav_bar.dart';
import '../content/content_detail_screen.dart';
import '../player/video_player_screen.dart';
import '../search/search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(HomeLoadRequested());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _navigateToContentDetail(BuildContext context, dynamic content) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ContentDetailScreen(
          contentId: content.uuid,
          initialContent: content,
        ),
      ),
    );
  }

  void _navigateToPlayer(BuildContext context, ContentModel content) async {
    // Get current profile from ProfileBloc
    final profileState = context.read<ProfileBloc>().state;
    
    if (profileState is! ProfileLoaded || profileState.currentProfile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a profile first')),
      );
      return;
    }

    final profileId = profileState.currentProfile!.id.toString();

    // Navigate to video player with PlaybackBloc
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (context) => sl<PlaybackBloc>(),
          child: VideoPlayerScreen(
            content: content,
            profileId: profileId,
          ),
        ),
      ),
    );
  }

  Widget _buildContentRow({
    required String title,
    required List<ContentModel> content,
    required BuildContext context,
  }) {
    return ContentRow(
      title: title,
      content: content,
      onContentTap: (content) => _navigateToContentDetail(context, content),
      onPlay: (content) => _navigateToPlayer(context, content),
      onAddToWatchlist: (content) {
        final profileState = context.read<ProfileBloc>().state;
        if (profileState is ProfileLoaded && profileState.currentProfile != null) {
          context.read<FavoritesBloc>().add(
                FavoriteToggleRequested(
                  contentId: content.id,
                  profileId: profileState.currentProfile!.id,
                ),
              );
        }
      },
      onRemoveFromWatchlist: (content) {
        final profileState = context.read<ProfileBloc>().state;
        if (profileState is ProfileLoaded && profileState.currentProfile != null) {
          context.read<FavoritesBloc>().add(
                FavoriteToggleRequested(
                  contentId: content.id,
                  profileId: profileState.currentProfile!.id,
                ),
              );
        }
      },
      onInfo: (content) => _navigateToContentDetail(context, content),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      drawer: const AppDrawer(),
      appBar: _currentIndex == 0
          ? AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              flexibleSpace: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.backgroundDark,
                      AppColors.backgroundDark.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
              leading: Builder(
                builder: (context) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () => Scaffold.of(context).openDrawer(),
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.blue600.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.blue400.withValues(alpha: 0.3),
                          width: 2,
                        ),
                      ),
                      child: const Icon(Icons.menu, size: 24, color: AppColors.blue400),
                    ),
                  ),
                ),
              ),
              title: Image.asset(
                'assets/images/logo.png',
                height: 40,
                fit: BoxFit.contain,
              ),
              centerTitle: true,
              actions: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: BlocBuilder<ProfileBloc, ProfileState>(
                    builder: (context, state) {
                      if (state is ProfileLoaded && state.currentProfile != null) {
                        final profile = state.currentProfile!;
                        return GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/profile-management');
                          },
                          child: Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [AppColors.blue600, AppColors.purple600],
                              ),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.blue400.withValues(alpha: 0.5),
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                profile.name[0].toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ],
            )
          : null,
      body: _buildBody(),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return _buildHomeTab();
      case 1:
        return _buildSearchTab();
      case 2:
        return _buildLibraryTab();
      case 3:
        return _buildProfileTab();
      default:
        return _buildHomeTab();
    }
  }

  Widget _buildHomeTab() {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return _buildLoadingState();
        }

        if (state is HomeError) {
          return _buildErrorState(state.message);
        }

        if (state is HomeLoaded) {
          return _buildLoadedState(state);
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildLoadingState() {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.backgroundGradient,
      ),
      child: const Center(
        child: CircularProgressIndicator(
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.backgroundGradient,
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: AppColors.error,
              ),
              const SizedBox(height: 16),
              Text(
                message,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  context.read<HomeBloc>().add(HomeLoadRequested());
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadedState(HomeLoaded state) {
    final isMobile = ResponsiveUtils.isMobile(context);

    return RefreshIndicator(
      onRefresh: () async {
        context.read<HomeBloc>().add(HomeRefreshRequested());
      },
      color: AppColors.primary,
      backgroundColor: AppColors.surfaceDark,
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // Hero Carousel
          if (state.featured.isNotEmpty)
            SliverToBoxAdapter(
              child: HeroCarousel(
                content: state.featured,
                onPlay: (content) {
                  _navigateToPlayer(context, content);
                },
                onInfo: (content) {
                  _navigateToContentDetail(context, content);
                },
                onAddToWatchlist: (content) {
                  final profileState = context.read<ProfileBloc>().state;
                  if (profileState is ProfileLoaded && profileState.currentProfile != null) {
                    context.read<FavoritesBloc>().add(
                          FavoriteToggleRequested(
                            contentId: content.id,
                            profileId: profileState.currentProfile!.id,
                          ),
                        );
                  }
                },
              ),
            ),

          // Content Sections spacing
          SliverToBoxAdapter(
            child: SizedBox(height: isMobile ? 16 : 32),
          ),

          // Trending Now
          if (state.trending.isNotEmpty)
            SliverToBoxAdapter(
              child: _buildContentRow(
                title: 'Trending Now',
                content: state.trending,
                context: context,
              ),
            ),

          SliverToBoxAdapter(
            child: SizedBox(height: isMobile ? 16 : 32),
          ),

          // New Releases
          if (state.newReleases.isNotEmpty)
            SliverToBoxAdapter(
              child: _buildContentRow(
                title: 'New Releases',
                content: state.newReleases,
                context: context,
              ),
            ),

          SliverToBoxAdapter(
            child: SizedBox(height: isMobile ? 16 : 32),
          ),

          // Movies
          if (state.movies.isNotEmpty)
            SliverToBoxAdapter(
              child: _buildContentRow(
                title: 'Movies',
                content: state.movies,
                context: context,
              ),
            ),

          SliverToBoxAdapter(
            child: SizedBox(height: isMobile ? 16 : 32),
          ),

          // TV Shows
          if (state.shows.isNotEmpty)
            SliverToBoxAdapter(
              child: _buildContentRow(
                title: 'TV Shows',
                content: state.shows,
                context: context,
              ),
            ),

          SliverToBoxAdapter(
            child: SizedBox(height: isMobile ? 16 : 32),
          ),

          // Skits
          if (state.skits.isNotEmpty)
            SliverToBoxAdapter(
              child: _buildContentRow(
                title: 'Skits',
                content: state.skits,
                context: context,
              ),
            ),

          SliverToBoxAdapter(
            child: SizedBox(height: isMobile ? 16 : 32),
          ),

          // Afrimations
          if (state.afrimations.isNotEmpty)
            SliverToBoxAdapter(
              child: _buildContentRow(
                title: 'Afrimations',
                content: state.afrimations,
                context: context,
              ),
            ),

          SliverToBoxAdapter(
            child: SizedBox(height: isMobile ? 16 : 32),
          ),

          // Real Estate
          if (state.realEstate.isNotEmpty)
            SliverToBoxAdapter(
              child: _buildContentRow(
                title: 'Real Estate',
                content: state.realEstate,
                context: context,
              ),
            ),

          // Empty State
          if (state.featured.isEmpty &&
              state.trending.isEmpty &&
              state.newReleases.isEmpty &&
              state.movies.isEmpty &&
              state.shows.isEmpty &&
              state.skits.isEmpty &&
              state.afrimations.isEmpty &&
              state.realEstate.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.movie_outlined,
                      size: 80,
                      color: AppColors.textSecondary.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No content available yet',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Check back soon for new content!',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Bottom Padding (for bottom nav bar)
          SliverToBoxAdapter(
            child: SizedBox(height: isMobile ? 80 : 48),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchTab() {
    return const SearchScreen();
  }

  Widget _buildLibraryTab() {
    // Navigate to My List screen
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_currentIndex == 2) {
        Navigator.pushNamed(context, '/my-list').then((_) {
          // Return to home tab after coming back
          if (mounted) {
            setState(() {
              _currentIndex = 0;
            });
          }
        });
      }
    });

    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.backgroundGradient,
      ),
      child: const Center(
        child: CircularProgressIndicator(
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildProfileTab() {
    // Navigate to account screen when account tab is selected
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_currentIndex == 3) {
        Navigator.pushNamed(context, '/account').then((_) {
          // Return to home tab after coming back from account
          if (mounted) {
            setState(() {
              _currentIndex = 0;
            });
          }
        });
      }
    });

    // Show a loading indicator while navigating
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.backgroundGradient,
      ),
      child: const Center(
        child: CircularProgressIndicator(
          color: AppColors.primary,
        ),
      ),
    );
  }
}
