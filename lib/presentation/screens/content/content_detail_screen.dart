import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../../data/models/content_model.dart';
import '../../../injection_container.dart';
import '../../blocs/content/content_bloc.dart';
import '../../blocs/content/content_event.dart';
import '../../blocs/content/content_state.dart';
import '../../blocs/playback/playback_bloc.dart';
import '../../blocs/profile/profile_bloc.dart';
import '../../blocs/profile/profile_state.dart';
import '../../widgets/content/content_row.dart';
import '../player/video_player_screen.dart';

class ContentDetailScreen extends StatefulWidget {
  final String contentId;
  final ContentModel? initialContent;

  const ContentDetailScreen({
    super.key,
    required this.contentId,
    this.initialContent,
  });

  @override
  State<ContentDetailScreen> createState() => _ContentDetailScreenState();
}

class _ContentDetailScreenState extends State<ContentDetailScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _showAppBar = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    
    // Load content detail if not provided
    if (widget.initialContent == null) {
      context.read<ContentBloc>().add(
            ContentDetailRequested(id: widget.contentId),
          );
    }
    
    // Load similar content
    context.read<ContentBloc>().add(
          SimilarContentRequested(id: widget.contentId),
        );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > 200 && !_showAppBar) {
      setState(() => _showAppBar = true);
    } else if (_scrollController.offset <= 200 && _showAppBar) {
      setState(() => _showAppBar = false);
    }
  }

  void _navigateToPlayer(ContentModel content) async {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(context),
      body: BlocBuilder<ContentBloc, ContentState>(
        builder: (context, state) {
          ContentModel? content = widget.initialContent;
          
          if (state is ContentDetailLoaded && state.content.uuid == widget.contentId) {
            content = state.content;
          }

          if (content == null && state is ContentLoading) {
            return _buildLoadingState();
          }

          if (content == null && state is ContentError) {
            return _buildErrorState(state.message);
          }

          if (content == null) {
            return _buildLoadingState();
          }

          return _buildContent(context, content, state);
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: _showAppBar
          ? AppColors.backgroundDark
          : Colors.transparent,
      elevation: _showAppBar ? 4 : 0,
      leading: IconButton(
        onPressed: () => Navigator.of(context).pop(),
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _showAppBar
                ? Colors.transparent
                : Colors.black.withValues(alpha: 0.5),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.arrow_back,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      title: _showAppBar
          ? BlocBuilder<ContentBloc, ContentState>(
              builder: (context, state) {
                ContentModel? content = widget.initialContent;
                if (state is ContentDetailLoaded) {
                  content = state.content;
                }
                return Text(
                  content?.title ?? '',
                  style: AppTextStyles.sectionTitle(),
                );
              },
            )
          : null,
      actions: [
        IconButton(
          onPressed: () {
            // TODO: Share functionality
            debugPrint('Share');
          },
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _showAppBar
                  ? Colors.transparent
                  : Colors.black.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.share_outlined,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.primary,
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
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
              style: AppTextStyles.body(color: AppColors.textPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, ContentModel content, ContentState state) {
    final isMobile = ResponsiveUtils.isMobile(context);
    
    return SingleChildScrollView(
      controller: _scrollController,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Section with Backdrop
          _buildHeroSection(context, content, isMobile),

          // Content Info Section
          Padding(
            padding: ResponsiveUtils.containerPadding(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: isMobile ? 24 : 32),

                // Title
                Text(
                  content.title,
                  style: isMobile
                      ? AppTextStyles.pageTitle()
                      : AppTextStyles.pageTitleLarge(),
                ),
                SizedBox(height: isMobile ? 16 : 24),

                // Metadata Row
                _buildMetadata(content, isMobile),
                SizedBox(height: isMobile ? 24 : 32),

                // Action Buttons
                _buildActionButtons(content, isMobile),
                SizedBox(height: isMobile ? 32 : 40),

                // Description
                if (content.description != null) ...[
                  Text(
                    content.description!,
                    style: isMobile
                        ? AppTextStyles.body(color: AppColors.textSecondary)
                        : AppTextStyles.bodyLarge(color: AppColors.textSecondary),
                  ),
                  SizedBox(height: isMobile ? 32 : 40),
                ],

                // Additional Info
                _buildAdditionalInfo(content, isMobile),
                SizedBox(height: isMobile ? 40 : 48),

                // Similar Content
                if (state is ContentLoaded && state.content.isNotEmpty) ...[
                  ContentRow(
                    title: 'More Like This',
                    content: state.content,
                    onContentTap: (similarContent) {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ContentDetailScreen(
                            contentId: similarContent.uuid,
                            initialContent: similarContent,
                          ),
                        ),
                      );
                    },
                    onPlay: (similarContent) {
                      debugPrint('Play: ${similarContent.title}');
                    },
                    onAddToWatchlist: (similarContent) {
                      debugPrint('Add to watchlist: ${similarContent.title}');
                    },
                    onRemoveFromWatchlist: (similarContent) {
                      debugPrint('Remove from watchlist: ${similarContent.title}');
                    },
                    onInfo: (similarContent) {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => ContentDetailScreen(
                            contentId: similarContent.uuid,
                            initialContent: similarContent,
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: isMobile ? 40 : 48),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context, ContentModel content, bool isMobile) {
    final heroHeight = ResponsiveUtils.heroHeight(context);

    return SizedBox(
      height: heroHeight,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Backdrop Image
          CachedNetworkImage(
            imageUrl: content.backdropUrl ?? content.posterUrl ?? '',
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.blue950, AppColors.blue900],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            errorWidget: (context, url, error) => Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.blue950, AppColors.blue900, AppColors.backgroundDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.movie_outlined,
                  size: 80,
                  color: AppColors.textSecondary.withValues(alpha: 0.5),
                ),
              ),
            ),
          ),

          // Gradient Overlays
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Color(0x99000000),
                  AppColors.backgroundDark,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.7, 1.0],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetadata(ContentModel content, bool isMobile) {
    return Wrap(
      spacing: isMobile ? 12 : 16,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        // Rating Badge
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 8 : 12,
            vertical: isMobile ? 4 : 6,
          ),
          decoration: BoxDecoration(
            color: AppColors.blue600,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
          child: Text(
            (content.maturityRating ?? 'ALL').toUpperCase(),
            style: AppTextStyles.badge(color: AppColors.textPrimary),
          ),
        ),

        // Year
        if (content.publishedAt != null)
          Text(
            content.publishedAt!.year.toString(),
            style: isMobile
                ? AppTextStyles.body(color: AppColors.textSecondary)
                : AppTextStyles.bodyLarge(color: AppColors.textSecondary),
          ),

        // Duration
        if (content.durationSeconds != null)
          Text(
            _formatDuration(content.durationSeconds!),
            style: isMobile
                ? AppTextStyles.body(color: AppColors.textSecondary)
                : AppTextStyles.bodyLarge(color: AppColors.textSecondary),
          ),

        // Type Badge
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 8 : 12,
            vertical: isMobile ? 4 : 6,
          ),
          decoration: BoxDecoration(
            color: content.isMovie ? AppColors.purple600 : AppColors.blue500,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
          child: Text(
            content.type.toUpperCase(),
            style: AppTextStyles.badge(color: AppColors.textPrimary),
          ),
        ),

        // HD Badge
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 6 : 8,
            vertical: isMobile ? 2 : 4,
          ),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.blue400, width: 1),
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
          child: Text(
            'HD',
            style: AppTextStyles.badge(color: AppColors.textPrimary),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(ContentModel content, bool isMobile) {
    return Wrap(
      spacing: isMobile ? 12 : 16,
      runSpacing: 12,
      children: [
        // Play Button
        ElevatedButton.icon(
          onPressed: () => _navigateToPlayer(content),
          icon: const Icon(Icons.play_arrow, size: 24),
          label: Text(
            'Play',
            style: isMobile
                ? AppTextStyles.button()
                : AppTextStyles.buttonLarge(),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.textPrimary,
            foregroundColor: AppColors.backgroundDark,
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 24 : 32,
              vertical: isMobile ? 14 : 16,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
          ),
        ),

        // Add to List Button
        OutlinedButton.icon(
          onPressed: () {
            // TODO: Add to watchlist
            debugPrint('Add to watchlist: ${content.title}');
          },
          icon: Icon(
            content.isFavorite == true ? Icons.check : Icons.add,
            size: 24,
          ),
          label: Text(
            content.isFavorite == true ? 'In My List' : 'My List',
            style: isMobile
                ? AppTextStyles.button(color: AppColors.textPrimary)
                : AppTextStyles.buttonLarge(color: AppColors.textPrimary),
          ),
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 24 : 32,
              vertical: isMobile ? 14 : 16,
            ),
            side: BorderSide(
              color: AppColors.blue700.withValues(alpha: 0.5),
              width: 1.5,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
          ),
        ),

        // Trailer Button (if available)
        if (content.trailerUrl != null)
          OutlinedButton.icon(
            onPressed: () {
              // TODO: Play trailer
              debugPrint('Play trailer: ${content.title}');
            },
            icon: const Icon(Icons.play_circle_outline, size: 24),
            label: Text(
              'Trailer',
              style: isMobile
                  ? AppTextStyles.button(color: AppColors.textPrimary)
                  : AppTextStyles.buttonLarge(color: AppColors.textPrimary),
            ),
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 24 : 32,
                vertical: isMobile ? 14 : 16,
              ),
              side: BorderSide(
                color: AppColors.blue700.withValues(alpha: 0.5),
                width: 1.5,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildAdditionalInfo(ContentModel content, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Genre
        if (content.genre != null) ...[
          _buildInfoRow(
            'Genre',
            content.genre!,
            isMobile,
          ),
          SizedBox(height: isMobile ? 12 : 16),
        ],

        // Category
        if (content.category != null) ...[
          _buildInfoRow(
            'Category',
            content.category!.name,
            isMobile,
          ),
          SizedBox(height: isMobile ? 12 : 16),
        ],

        // Tags
        if (content.tags != null && content.tags!.isNotEmpty) ...[
          _buildInfoRow(
            'Tags',
            content.tags!.join(', '),
            isMobile,
          ),
          SizedBox(height: isMobile ? 12 : 16),
        ],

        // Views
        _buildInfoRow(
          'Views',
          '${(content.viewsCount ?? 0).toString()} views',
          isMobile,
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value, bool isMobile) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: isMobile ? 80 : 100,
          child: Text(
            '$label:',
            style: isMobile
                ? AppTextStyles.body(color: AppColors.textSecondary)
                : AppTextStyles.bodyLarge(color: AppColors.textSecondary),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: isMobile
                ? AppTextStyles.body(color: AppColors.textPrimary)
                : AppTextStyles.bodyLarge(color: AppColors.textPrimary),
          ),
        ),
      ],
    );
  }

  String _formatDuration(int seconds) {
    final duration = Duration(seconds: seconds);
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else {
      return '${minutes}m';
    }
  }
}
