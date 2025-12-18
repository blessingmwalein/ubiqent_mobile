import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../../data/models/content_model.dart';

class ContentCard extends StatefulWidget {
  final ContentModel content;
  final VoidCallback? onTap;
  final VoidCallback? onPlay;
  final VoidCallback? onAddToWatchlist;
  final VoidCallback? onRemoveFromWatchlist;
  final VoidCallback? onInfo;
  final bool priority;

  const ContentCard({
    super.key,
    required this.content,
    this.onTap,
    this.onPlay,
    this.onAddToWatchlist,
    this.onRemoveFromWatchlist,
    this.onInfo,
    this.priority = false,
  });

  @override
  State<ContentCard> createState() => _ContentCardState();
}

class _ContentCardState extends State<ContentCard>
    with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleHover(bool isHovered) {
    if (ResponsiveUtils.isTouchDevice(context)) return;
    
    setState(() {
      _isHovered = isHovered;
    });

    if (isHovered) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveUtils.isMobile(context);
    final aspectRatio = ResponsiveUtils.cardAspectRatio(context);

    return MouseRegion(
      onEnter: (_) => _handleHover(true),
      onExit: (_) => _handleHover(false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              boxShadow: _isHovered && !isMobile
                  ? [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.5),
                        blurRadius: 40,
                        spreadRadius: 0,
                        offset: const Offset(0, 10),
                      ),
                    ]
                  : null,
            ),
            child: AspectRatio(
              aspectRatio: aspectRatio,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Background Image
                    _buildImage(isMobile),

                    // Progress Bar
                    if (widget.content.watchProgress != null &&
                        widget.content.watchProgress! > 0)
                      _buildProgressBar(),

                    // Gradient Overlay
                    _buildGradientOverlay(isMobile),

                    // Type Badge (Always Visible)
                    _buildTypeBadge(isMobile),

                    // Content Info (Always visible on mobile, hover on desktop)
                    _buildContentInfo(isMobile),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImage(bool isMobile) {
    return CachedNetworkImage(
      imageUrl: widget.content.posterUrl ?? widget.content.thumbnailUrl ?? '',
      fit: BoxFit.cover,
      placeholder: (context, url) => Container(
        color: AppColors.grey800,
        child: const Center(
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
        ),
      ),
      errorWidget: (context, url, error) => Container(
        color: AppColors.grey800,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.movie_outlined,
                size: isMobile ? 40 : 48,
                color: AppColors.textSecondary,
              ),
              const SizedBox(height: 8),
              Text(
                widget.content.title.isNotEmpty
                    ? widget.content.title[0].toUpperCase()
                    : '?',
                style: TextStyle(
                  fontSize: isMobile ? 32 : 48,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 1,
        color: AppColors.grey700,
        child: FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: (widget.content.watchProgress ?? 0).clamp(0.0, 1.0),
          child: Container(
            color: AppColors.blue600,
          ),
        ),
      ),
    );
  }

  Widget _buildGradientOverlay(bool isMobile) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: isMobile || _isHovered ? 1.0 : 0.7,
      child: Container(
        decoration: BoxDecoration(
          gradient: isMobile
              ? AppColors.cardOverlayGradientMobile
              : (_isHovered
                  ? AppColors.cardOverlayGradient
                  : const LinearGradient(
                      colors: [
                        Color(0xB3000000),
                        Colors.transparent,
                      ],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      stops: [0.0, 0.5],
                    )),
        ),
      ),
    );
  }

  Widget _buildTypeBadge(bool isMobile) {
    final isShow = widget.content.type == 'show';

    return Positioned(
      top: isMobile ? 8 : 12,
      right: isMobile ? 8 : 12,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 8 : 10,
          vertical: isMobile ? 4 : 6,
        ),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Text(
          isShow ? 'Series' : 'Movie',
          style: AppTextStyles.badgeSmall(color: AppColors.textPrimary),
        ),
      ),
    );
  }

  Widget _buildContentInfo(bool isMobile) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      bottom: 0,
      left: 0,
      right: 0,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 300),
        opacity: isMobile || _isHovered ? 1.0 : 0.0,
        child: Container(
          padding: EdgeInsets.all(isMobile ? 12 : 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Action Buttons
              _buildActionButtons(isMobile),

              SizedBox(height: isMobile ? 8 : 12),

              // Title
              Text(
                widget.content.title,
                style: isMobile
                    ? AppTextStyles.cardTitle()
                    : AppTextStyles.cardTitleLarge(),
                maxLines: isMobile ? 1 : 2,
                overflow: TextOverflow.ellipsis,
              ),

              SizedBox(height: isMobile ? 4 : 6),

              // Metadata
              _buildMetadata(isMobile),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(bool isMobile) {
    final isInWatchlist = widget.content.isFavorite ?? false;

    return Row(
      children: [
        // Play Button
        if (isMobile)
          _buildCircularButton(
            icon: Icons.play_arrow,
            onPressed: widget.onPlay ?? widget.onTap,
            isPrimary: true,
            size: 48,
          )
        else
          Expanded(
            child: _buildRectangularButton(
              icon: Icons.play_arrow,
              label: 'Play',
              onPressed: widget.onPlay ?? widget.onTap,
              isPrimary: true,
            ),
          ),

        SizedBox(width: isMobile ? 8 : 12),

        // Watchlist Button
        _buildCircularButton(
          icon: isInWatchlist ? Icons.check : Icons.add,
          onPressed: isInWatchlist
              ? widget.onRemoveFromWatchlist
              : widget.onAddToWatchlist,
          isPrimary: false,
          size: isMobile ? 44 : 40,
          iconColor: isInWatchlist ? AppColors.success : null,
        ),

        // Info Button (Desktop only)
        if (!isMobile) ...[
          const SizedBox(width: 12),
          _buildCircularButton(
            icon: Icons.info_outline,
            onPressed: widget.onInfo ?? widget.onTap,
            isPrimary: false,
            size: 40,
          ),
        ],
      ],
    );
  }

  Widget _buildCircularButton({
    required IconData icon,
    required VoidCallback? onPressed,
    required bool isPrimary,
    required double size,
    Color? iconColor,
  }) {
    return Material(
      color: isPrimary
          ? AppColors.textPrimary
          : Colors.grey.shade800.withValues(alpha: 0.9),
      borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            border: isPrimary
                ? null
                : Border.all(
                    color: AppColors.grey600,
                    width: 1,
                  ),
          ),
          child: Icon(
            icon,
            color: iconColor ??
                (isPrimary ? AppColors.backgroundDark : AppColors.textPrimary),
            size: size * 0.45,
          ),
        ),
      ),
    );
  }

  Widget _buildRectangularButton({
    required IconData icon,
    required String label,
    required VoidCallback? onPressed,
    required bool isPrimary,
  }) {
    return Material(
      color: isPrimary
          ? AppColors.textPrimary
          : Colors.grey.shade800.withValues(alpha: 0.9),
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        child: Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            border: isPrimary
                ? null
                : Border.all(
                    color: AppColors.grey600,
                    width: 1,
                  ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isPrimary
                    ? AppColors.backgroundDark
                    : AppColors.textPrimary,
                size: 14,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: AppTextStyles.buttonSmall(
                  color: isPrimary
                      ? AppColors.backgroundDark
                      : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetadata(bool isMobile) {
    final metadata = <Widget>[];

    // Rating Badge
    metadata.add(
      Container(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 6 : 8,
          vertical: isMobile ? 2 : 4,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey500, width: 1),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Text(
          widget.content.maturityRating ?? 'ALL',
          style: AppTextStyles.extraSmallBold(color: AppColors.textPrimary),
        ),
      ),
    );

    // Year (from publishedAt)
    if (widget.content.publishedAt != null) {
      metadata.add(
        Text(
          widget.content.publishedAt!.year.toString(),
          style: AppTextStyles.extraSmallMedium(color: AppColors.textMuted),
        ),
      );
    }

    // Duration
    if (widget.content.durationSeconds != null && !isMobile) {
      final duration = Duration(seconds: widget.content.durationSeconds!);
      final minutes = duration.inMinutes;
      metadata.add(
        Text(
          '${minutes}m',
          style: AppTextStyles.extraSmallMedium(color: AppColors.textMuted),
        ),
      );
    }

    return Wrap(
      spacing: isMobile ? 4 : 8,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: metadata,
    );
  }
}
