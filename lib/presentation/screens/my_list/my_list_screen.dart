import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../blocs/favorites/favorites_bloc.dart';
import '../../blocs/favorites/favorites_event.dart';
import '../../blocs/favorites/favorites_state.dart';
import '../../blocs/profile/profile_bloc.dart';
import '../../blocs/profile/profile_state.dart';
import '../../widgets/content/content_card.dart';
import '../content/content_detail_screen.dart';

class MyListScreen extends StatefulWidget {
  const MyListScreen({super.key});

  @override
  State<MyListScreen> createState() => _MyListScreenState();
}

class _MyListScreenState extends State<MyListScreen> {
  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  void _loadFavorites() {
    final profileState = context.read<ProfileBloc>().state;
    if (profileState is ProfileLoaded && profileState.currentProfile != null) {
      context.read<FavoritesBloc>().add(
            FavoritesLoadRequested(profileId: profileState.currentProfile!.id!),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveUtils.isMobile(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              _buildHeader(context, isMobile),

              // Content
              Expanded(
                child: BlocConsumer<FavoritesBloc, FavoritesState>(
                  listener: (context, state) {
                    if (state is FavoriteToggled) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.message),
                          backgroundColor: state.isFavorited
                              ? Colors.green
                              : AppColors.textSecondary,
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    } else if (state is FavoritesError) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.message),
                          backgroundColor: AppColors.error,
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    if (state is FavoritesLoading) {
                      return _buildLoadingState(isMobile);
                    }

                    if (state is FavoritesLoaded) {
                      if (state.favorites.isEmpty) {
                        return _buildEmptyState(context, isMobile);
                      }
                      return _buildContentGrid(context, state, isMobile);
                    }

                    if (state is FavoritesError) {
                      return _buildErrorState(state.message, isMobile);
                    }

                    return _buildEmptyState(context, isMobile);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isMobile) {
    return Container(
      padding: ResponsiveUtils.containerPadding(context).copyWith(
        top: isMobile ? 16 : 24,
        bottom: isMobile ? 16 : 24,
      ),
      child: Row(
        children: [
          // Back Button (mobile only)
          if (isMobile) ...[
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.blue600.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.blue400.withValues(alpha: 0.3),
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  Icons.arrow_back,
                  size: 20,
                  color: AppColors.blue400,
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],

          // Title with Icon
          Container(
            padding: EdgeInsets.all(isMobile ? 10 : 12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF3B82F6), Color(0xFF9333EA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
            child: Icon(
              Icons.favorite,
              size: isMobile ? 20 : 24,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShaderMask(
                  shaderCallback: (bounds) =>
                      AppColors.primaryGradient.createShader(bounds),
                  child: Text(
                    'My List',
                    style: isMobile
                        ? AppTextStyles.pageTitle()
                        : AppTextStyles.pageTitleLarge(),
                  ),
                ),
                if (!isMobile)
                  Text(
                    'Your personal collection of saved content',
                    style: AppTextStyles.body(color: AppColors.textSecondary),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState(bool isMobile) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: AppColors.primary),
          SizedBox(height: isMobile ? 16 : 24),
          Text(
            'Loading your favorites...',
            style: AppTextStyles.body(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, bool isMobile) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 24 : 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border,
              size: isMobile ? 64 : 80,
              color: AppColors.textSecondary.withValues(alpha: 0.5),
            ),
            SizedBox(height: isMobile ? 16 : 24),
            Text(
              'Your list is empty',
              style: isMobile
                  ? AppTextStyles.sectionTitle(color: AppColors.textPrimary)
                  : AppTextStyles.pageTitle(color: AppColors.textPrimary),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: isMobile ? 8 : 12),
            Text(
              'Start adding movies and shows to your list to watch them later',
              style: isMobile
                  ? AppTextStyles.body(color: AppColors.textSecondary)
                  : AppTextStyles.bodyLarge(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: isMobile ? 24 : 32),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blue600,
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 24 : 32,
                  vertical: isMobile ? 12 : 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
              ),
              child: Text(
                'Browse Content',
                style: TextStyle(
                  fontSize: isMobile ? 14 : 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(String message, bool isMobile) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 24 : 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: isMobile ? 64 : 80,
              color: AppColors.error,
            ),
            SizedBox(height: isMobile ? 16 : 24),
            Text(
              'Oops! Something went wrong',
              style: isMobile
                  ? AppTextStyles.sectionTitle(color: AppColors.textPrimary)
                  : AppTextStyles.pageTitle(color: AppColors.textPrimary),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: isMobile ? 8 : 12),
            Text(
              message,
              style: AppTextStyles.body(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: isMobile ? 24 : 32),
            ElevatedButton(
              onPressed: _loadFavorites,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blue600,
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 24 : 32,
                  vertical: isMobile ? 12 : 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
              ),
              child: Text(
                'Try Again',
                style: TextStyle(
                  fontSize: isMobile ? 14 : 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentGrid(
    BuildContext context,
    FavoritesLoaded state,
    bool isMobile,
  ) {
    final screenWidth = ResponsiveUtils.screenWidth(context);
    final cardWidth = screenWidth * ResponsiveUtils.cardWidthPercentage(context);
    final crossAxisCount = (screenWidth / cardWidth).floor().clamp(2, 6);

    final profileState = context.read<ProfileBloc>().state;
    final currentProfileId = profileState is ProfileLoaded && profileState.currentProfile != null
        ? profileState.currentProfile!.id!
        : 0;

    return GridView.builder(
      padding: ResponsiveUtils.containerPadding(context).copyWith(
        top: isMobile ? 16 : 24,
        bottom: isMobile ? 80 : 24,
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: ResponsiveUtils.cardAspectRatio(context),
        crossAxisSpacing: isMobile ? 8 : 16,
        mainAxisSpacing: isMobile ? 12 : 20,
      ),
      itemCount: state.favorites.length,
      itemBuilder: (context, index) {
        final favorite = state.favorites[index];
        final content = favorite.contentItem;

        return ContentCard(
          content: content,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ContentDetailScreen(
                  contentId: content.uuid,
                  initialContent: content,
                ),
              ),
            );
          },
          onPlay: () {
            debugPrint('Play: ${content.title}');
          },
          onAddToWatchlist: () {
            context.read<FavoritesBloc>().add(
                  FavoriteToggleRequested(
                    contentId: content.id!,
                    profileId: currentProfileId,
                  ),
                );
          },
          onRemoveFromWatchlist: () {
            context.read<FavoritesBloc>().add(
                  FavoriteToggleRequested(
                    contentId: content.id!,
                    profileId: currentProfileId,
                  ),
                );
          },
          onInfo: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ContentDetailScreen(
                  contentId: content.uuid,
                  initialContent: content,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
