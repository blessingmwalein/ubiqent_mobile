import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../../data/models/content_model.dart';
import '../../widgets/content/content_card.dart';
import '../content/content_detail_screen.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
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

              // Tab Bar
              _buildTabBar(context, isMobile),

              // Tab Views
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildMyListTab(context, isMobile),
                    _buildContinueWatchingTab(context, isMobile),
                    _buildWatchHistoryTab(context, isMobile),
                  ],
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
              icon: const Icon(
                Icons.arrow_back,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(width: 8),
          ],

          // Title
          Text(
            'My Library',
            style: isMobile
                ? AppTextStyles.pageTitle()
                : AppTextStyles.pageTitleLarge(),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar(BuildContext context, bool isMobile) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.blue700.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
      ),
      child: TabBar(
        controller: _tabController,
        indicatorColor: AppColors.primary,
        indicatorWeight: 3,
        labelColor: AppColors.textPrimary,
        unselectedLabelColor: AppColors.textSecondary,
        labelStyle: isMobile
            ? AppTextStyles.button()
            : AppTextStyles.buttonLarge(),
        unselectedLabelStyle: isMobile
            ? AppTextStyles.button()
            : AppTextStyles.buttonLarge(),
        tabs: const [
          Tab(text: 'My List'),
          Tab(text: 'Continue Watching'),
          Tab(text: 'History'),
        ],
      ),
    );
  }

  Widget _buildMyListTab(BuildContext context, bool isMobile) {
    // TODO: Load favorites from API
    final List<ContentModel> favorites = [];

    if (favorites.isEmpty) {
      return _buildEmptyState(
        icon: Icons.favorite_border,
        title: 'Your list is empty',
        message: 'Add movies and shows to your list to watch them later',
      );
    }

    return _buildContentGrid(context, favorites, isMobile);
  }

  Widget _buildContinueWatchingTab(BuildContext context, bool isMobile) {
    // TODO: Load continue watching from API
    final List<ContentModel> continueWatching = [];

    if (continueWatching.isEmpty) {
      return _buildEmptyState(
        icon: Icons.play_circle_outline,
        title: 'Nothing to continue',
        message: 'Start watching something to see it here',
      );
    }

    return _buildContentGrid(context, continueWatching, isMobile);
  }

  Widget _buildWatchHistoryTab(BuildContext context, bool isMobile) {
    // TODO: Load watch history from API
    final List<ContentModel> history = [];

    if (history.isEmpty) {
      return _buildEmptyState(
        icon: Icons.history,
        title: 'No watch history',
        message: 'Your watch history will appear here',
      );
    }

    return _buildContentGrid(context, history, isMobile);
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String message,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 80,
              color: AppColors.textSecondary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: AppTextStyles.sectionTitle(color: AppColors.textPrimary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: AppTextStyles.body(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentGrid(
    BuildContext context,
    List<ContentModel> content,
    bool isMobile,
  ) {
    final screenWidth = ResponsiveUtils.screenWidth(context);
    final cardWidth = screenWidth * ResponsiveUtils.cardWidthPercentage(context);
    final crossAxisCount = (screenWidth / cardWidth).floor().clamp(2, 6);

    return GridView.builder(
      padding: ResponsiveUtils.containerPadding(context).copyWith(
        top: isMobile ? 16 : 24,
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: ResponsiveUtils.cardAspectRatio(context),
        crossAxisSpacing: isMobile ? 8 : 16,
        mainAxisSpacing: isMobile ? 12 : 20,
      ),
      itemCount: content.length,
      itemBuilder: (context, index) {
        return ContentCard(
          content: content[index],
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ContentDetailScreen(
                  contentId: content[index].uuid,
                  initialContent: content[index],
                ),
              ),
            );
          },
          onPlay: () {
            debugPrint('Play: ${content[index].title}');
          },
          onAddToWatchlist: () {
            debugPrint('Add to watchlist: ${content[index].title}');
          },
          onRemoveFromWatchlist: () {
            debugPrint('Remove from watchlist: ${content[index].title}');
          },
          onInfo: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ContentDetailScreen(
                  contentId: content[index].uuid,
                  initialContent: content[index],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
