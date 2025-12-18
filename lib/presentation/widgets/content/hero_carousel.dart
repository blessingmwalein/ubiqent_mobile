import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../../data/models/content_model.dart';

class HeroCarousel extends StatefulWidget {
  final List<ContentModel> content;
  final Function(ContentModel)? onPlay;
  final Function(ContentModel)? onInfo;
  final Function(ContentModel)? onAddToWatchlist;

  const HeroCarousel({
    super.key,
    required this.content,
    this.onPlay,
    this.onInfo,
    this.onAddToWatchlist,
  });

  @override
  State<HeroCarousel> createState() => _HeroCarouselState();
}

class _HeroCarouselState extends State<HeroCarousel> {
  int _currentSlide = 0;
  bool _isAutoPlaying = true;
  bool _isTransitioning = false;
  Timer? _autoPlayTimer;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    _startAutoPlay();
  }

  @override
  void dispose() {
    _autoPlayTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    _autoPlayTimer?.cancel();
    if (!_isAutoPlaying || widget.content.length <= 1) return;

    _autoPlayTimer = Timer.periodic(const Duration(seconds: 6), (timer) {
      if (!mounted) return;
      
      setState(() {
        _isTransitioning = true;
      });

      final nextSlide = (_currentSlide + 1) % widget.content.length;
      _pageController.animateToPage(
        nextSlide,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );

      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          setState(() {
            _isTransitioning = false;
          });
        }
      });
    });
  }

  void _goToSlide(int index) {
    setState(() {
      _isTransitioning = true;
      _isAutoPlaying = false;
    });

    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _isTransitioning = false;
        });
      }
    });

    // Resume auto-play after 10 seconds
    Future.delayed(const Duration(seconds: 10), () {
      if (mounted) {
        setState(() {
          _isAutoPlaying = true;
        });
        _startAutoPlay();
      }
    });
  }

  void _nextSlide() {
    _goToSlide((_currentSlide + 1) % widget.content.length);
  }

  void _prevSlide() {
    _goToSlide((_currentSlide - 1 + widget.content.length) % widget.content.length);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.content.isEmpty) return const SizedBox.shrink();

    final isMobile = ResponsiveUtils.isMobile(context);
    final heroHeight = ResponsiveUtils.heroHeight(context);
    final featuredContent = widget.content.take(5).toList();

    return SizedBox(
      height: heroHeight,
      child: Stack(
        children: [
          // Page View
          PageView.builder(
            controller: _pageController,
            itemCount: featuredContent.length,
            onPageChanged: (index) {
              setState(() {
                _currentSlide = index;
              });
            },
            itemBuilder: (context, index) {
              return _buildSlide(context, featuredContent[index], isMobile);
            },
          ),

          // Navigation Arrows (Desktop only)
          if (!isMobile && featuredContent.length > 1) ...[
            _buildNavigationArrow(
              alignment: Alignment.centerLeft,
              icon: Icons.chevron_left,
              onPressed: _prevSlide,
            ),
            _buildNavigationArrow(
              alignment: Alignment.centerRight,
              icon: Icons.chevron_right,
              onPressed: _nextSlide,
            ),
          ],

          // Slide Indicators (Bottom Right)
          if (featuredContent.length > 1)
            Positioned(
              bottom: isMobile ? 16 : 24,
              right: isMobile ? 16 : 24,
              child: _buildSlideIndicators(featuredContent.length, isMobile),
            ),
        ],
      ),
    );
  }

  Widget _buildSlide(BuildContext context, ContentModel content, bool isMobile) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Background Image
        _buildBackgroundImage(content),

        // Gradient Overlays
        _buildGradientOverlays(),

        // Content Info
        _buildContentInfo(context, content, isMobile),
      ],
    );
  }

  Widget _buildBackgroundImage(ContentModel content) {
    return CachedNetworkImage(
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.movie_outlined,
                size: 80,
                color: AppColors.textSecondary,
              ),
              const SizedBox(height: 16),
              Text(
                content.title,
                style: AppTextStyles.pageTitle(),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGradientOverlays() {
    return Stack(
      children: [
        // Top to bottom gradient
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.backgroundDark,
                Color(0x99000000),
                Colors.transparent,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0.0, 0.3, 0.6],
            ),
          ),
        ),
        // Left to right gradient (for text readability)
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.blue950,
                Colors.transparent,
              ],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              stops: [0.0, 0.5],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContentInfo(BuildContext context, ContentModel content, bool isMobile) {
    return Positioned(
      bottom: isMobile ? 80 : 64,
      left: 0,
      right: 0,
      child: Padding(
        padding: ResponsiveUtils.containerPadding(context),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: isMobile
                ? double.infinity
                : (ResponsiveUtils.isDesktop(context) ? 1280 : 768),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Title
              Text(
                content.title,
                style: isMobile
                    ? AppTextStyles.hero()
                    : (ResponsiveUtils.isDesktop(context)
                        ? AppTextStyles.heroLarge()
                        : AppTextStyles.hero()),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              SizedBox(height: isMobile ? 12 : 24),

              // Metadata
              _buildMetadata(content, isMobile),

              SizedBox(height: isMobile ? 16 : 24),

              // Action Buttons
              _buildActionButtons(content, isMobile),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetadata(ContentModel content, bool isMobile) {
    return Wrap(
      spacing: isMobile ? 8 : 16,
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
            content.maturityRating ?? 'ALL',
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
        if (content.durationSeconds != null && !isMobile)
          Text(
            '${Duration(seconds: content.durationSeconds!).inMinutes}m',
            style: AppTextStyles.bodyLarge(color: AppColors.textSecondary),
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
    return Row(
      children: [
        // Play Button
        Expanded(
          flex: isMobile ? 1 : 0,
          child: ElevatedButton(
            onPressed: () => widget.onPlay?.call(content),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.textPrimary,
              foregroundColor: AppColors.backgroundDark,
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 16 : 40,
                vertical: isMobile ? 12 : 16,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.play_arrow,
                  size: isMobile ? 20 : 24,
                ),
                SizedBox(width: isMobile ? 4 : 8),
                Text(
                  'Play',
                  style: isMobile
                      ? AppTextStyles.button()
                      : AppTextStyles.buttonLarge(),
                ),
              ],
            ),
          ),
        ),

        SizedBox(width: isMobile ? 8 : 16),

        // More Info Button
        Expanded(
          flex: isMobile ? 1 : 0,
          child: ElevatedButton(
            onPressed: () => widget.onInfo?.call(content),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white.withValues(alpha: 0.2),
              foregroundColor: AppColors.textPrimary,
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 16 : 40,
                vertical: isMobile ? 12 : 16,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.info_outline,
                  size: isMobile ? 20 : 24,
                ),
                SizedBox(width: isMobile ? 4 : 8),
                Text(
                  isMobile ? 'Info' : 'More Info',
                  style: isMobile
                      ? AppTextStyles.button()
                      : AppTextStyles.buttonLarge(),
                ),
              ],
            ),
          ),
        ),

        // My List Button (Desktop only)
        if (!isMobile) ...[
          const SizedBox(width: 16),
          ElevatedButton(
            onPressed: () => widget.onAddToWatchlist?.call(content),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white.withValues(alpha: 0.1),
              foregroundColor: AppColors.textPrimary,
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 16,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.add, size: 24),
                const SizedBox(width: 8),
                Text(
                  'My List',
                  style: AppTextStyles.buttonLarge(),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildNavigationArrow({
    required Alignment alignment,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Align(
      alignment: alignment,
      child: Container(
        width: 64,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.black.withValues(alpha: 0.8),
              Colors.transparent,
            ],
            begin: alignment == Alignment.centerLeft
                ? Alignment.centerLeft
                : Alignment.centerRight,
            end: alignment == Alignment.centerLeft
                ? Alignment.centerRight
                : Alignment.centerLeft,
          ),
        ),
        child: Center(
          child: Material(
            color: Colors.black.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Icon(
                  icon,
                  color: AppColors.textPrimary,
                  size: 24,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSlideIndicators(int count, bool isMobile) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (index) {
        final isActive = index == _currentSlide;
        return GestureDetector(
          onTap: () => _goToSlide(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: isActive ? (isMobile ? 24 : 40) : (isMobile ? 16 : 24),
            height: isMobile ? 4 : 6,
            margin: EdgeInsets.symmetric(horizontal: isMobile ? 3 : 4),
            decoration: BoxDecoration(
              color: isActive
                  ? AppColors.textPrimary
                  : Colors.white.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              boxShadow: isActive
                  ? [
                      BoxShadow(
                        color: AppColors.textPrimary.withValues(alpha: 0.5),
                        blurRadius: 8,
                        spreadRadius: 0,
                      ),
                    ]
                  : null,
            ),
          ),
        );
      }),
    );
  }
}
