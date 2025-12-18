import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../../data/models/content_model.dart';
import 'content_card.dart';

class ContentRow extends StatefulWidget {
  final String title;
  final List<ContentModel> content;
  final Function(ContentModel)? onContentTap;
  final Function(ContentModel)? onPlay;
  final Function(ContentModel)? onAddToWatchlist;
  final Function(ContentModel)? onRemoveFromWatchlist;
  final Function(ContentModel)? onInfo;
  final bool priority;

  const ContentRow({
    super.key,
    required this.title,
    required this.content,
    this.onContentTap,
    this.onPlay,
    this.onAddToWatchlist,
    this.onRemoveFromWatchlist,
    this.onInfo,
    this.priority = false,
  });

  @override
  State<ContentRow> createState() => _ContentRowState();
}

class _ContentRowState extends State<ContentRow> {
  final ScrollController _scrollController = ScrollController();
  bool _canScrollLeft = false;
  bool _canScrollRight = false;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateScrollButtons);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateScrollButtons();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _updateScrollButtons() {
    if (!mounted) return;
    setState(() {
      _canScrollLeft = _scrollController.hasClients &&
          _scrollController.offset > 0;
      _canScrollRight = _scrollController.hasClients &&
          _scrollController.offset <
              _scrollController.position.maxScrollExtent;
    });
  }

  void _scrollLeft() {
    final screenWidth = MediaQuery.of(context).size.width;
    final scrollAmount = screenWidth * 0.8;
    _scrollController.animateTo(
      (_scrollController.offset - scrollAmount).clamp(0.0, double.infinity),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _scrollRight() {
    final screenWidth = MediaQuery.of(context).size.width;
    final scrollAmount = screenWidth * 0.8;
    _scrollController.animateTo(
      _scrollController.offset + scrollAmount,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.content.isEmpty) return const SizedBox.shrink();

    final isMobile = ResponsiveUtils.isMobile(context);
    final cardWidth = ResponsiveUtils.screenWidth(context) *
        ResponsiveUtils.cardWidthPercentage(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Padding(
            padding: ResponsiveUtils.containerPadding(context).copyWith(
              top: 0,
              bottom: isMobile ? 12 : 16,
            ),
            child: Text(
              widget.title,
              style: isMobile
                  ? AppTextStyles.contentRowTitle()
                  : AppTextStyles.contentRowTitleLarge(),
            ),
          ),

          // Content Row with Navigation
          SizedBox(
            height: cardWidth / ResponsiveUtils.cardAspectRatio(context) + 16,
            child: Stack(
              children: [
                // Scrollable Content
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: ListView.builder(
                    controller: _scrollController,
                    scrollDirection: Axis.horizontal,
                    padding: ResponsiveUtils.containerPadding(context),
                    itemCount: widget.content.length,
                    itemBuilder: (context, index) {
                      return Container(
                        width: cardWidth,
                        margin: EdgeInsets.only(
                          right: isMobile ? 8 : 16,
                        ),
                        child: ContentCard(
                          content: widget.content[index],
                          onTap: () => widget.onContentTap?.call(widget.content[index]),
                          onPlay: () => widget.onPlay?.call(widget.content[index]),
                          onAddToWatchlist: () =>
                              widget.onAddToWatchlist?.call(widget.content[index]),
                          onRemoveFromWatchlist: () =>
                              widget.onRemoveFromWatchlist?.call(widget.content[index]),
                          onInfo: () => widget.onInfo?.call(widget.content[index]),
                          priority: widget.priority && index < 5,
                        ),
                      );
                    },
                  ),
                ),

                // Left Navigation Arrow (Desktop only)
                if (!isMobile && _canScrollLeft)
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: _isHovered ? 1.0 : 0.0,
                      child: _buildNavigationButton(
                        icon: Icons.chevron_left,
                        onPressed: _scrollLeft,
                        alignment: Alignment.centerLeft,
                      ),
                    ),
                  ),

                // Right Navigation Arrow (Desktop only)
                if (!isMobile && _canScrollRight)
                  Positioned(
                    right: 0,
                    top: 0,
                    bottom: 0,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: _isHovered ? 1.0 : 0.0,
                      child: _buildNavigationButton(
                        icon: Icons.chevron_right,
                        onPressed: _scrollRight,
                        alignment: Alignment.centerRight,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButton({
    required IconData icon,
    required VoidCallback onPressed,
    required Alignment alignment,
  }) {
    return Container(
      width: 64,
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
    );
  }
}
