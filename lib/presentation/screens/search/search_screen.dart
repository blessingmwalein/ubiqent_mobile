import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../../data/models/content_model.dart';
import '../../blocs/content/content_bloc.dart';
import '../../blocs/content/content_event.dart';
import '../../blocs/content/content_state.dart';
import '../../widgets/content/content_card.dart';
import '../content/content_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // Load all content initially
    context.read<ContentBloc>().add(const ContentLoadRequested());
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    if (query.trim().isEmpty) {
      // Load all content if search is cleared
      context.read<ContentBloc>().add(const ContentLoadRequested());
    } else {
      context.read<ContentBloc>().add(ContentSearchRequested(query: query));
    }
  }

  void _clearSearch() {
    _searchController.clear();
    _performSearch('');
    _searchFocusNode.unfocus();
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
              // Search Bar
              _buildSearchBar(context, isMobile),

              // Search Results
              Expanded(
                child: BlocBuilder<ContentBloc, ContentState>(
                  builder: (context, state) {
                    if (state is ContentLoading) {
                      return _buildLoadingState();
                    }

                    if (state is ContentError) {
                      return _buildErrorState(state.message);
                    }

                    if (state is ContentSearchLoaded) {
                      return _buildSearchResults(
                        context,
                        state.content,
                        state.query,
                        isMobile,
                      );
                    }

                    if (state is ContentLoaded) {
                      return _buildBrowseContent(
                        context,
                        state.content,
                        isMobile,
                      );
                    }

                    return _buildEmptyState();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context, bool isMobile) {
    return Container(
      padding: ResponsiveUtils.containerPadding(context).copyWith(
        top: isMobile ? 16 : 24,
        bottom: isMobile ? 16 : 24,
      ),
      decoration: BoxDecoration(
        color: AppColors.backgroundDark.withValues(alpha: 0.8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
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

          // Search Field
          Expanded(
            child: TextField(
              controller: _searchController,
              focusNode: _searchFocusNode,
              autofocus: !isMobile,
              style: AppTextStyles.body(color: AppColors.textPrimary),
              decoration: InputDecoration(
                hintText: 'Search movies, shows...',
                hintStyle: AppTextStyles.body(color: AppColors.textSecondary),
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.blue300,
                  size: 24,
                ),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          Icons.clear,
                          color: AppColors.textSecondary,
                          size: 20,
                        ),
                        onPressed: _clearSearch,
                      )
                    : null,
                filled: true,
                fillColor: AppColors.inputColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 16 : 20,
                  vertical: isMobile ? 12 : 16,
                ),
              ),
              onChanged: (value) {
                setState(() {}); // Update to show/hide clear button
              },
              onSubmitted: _performSearch,
              textInputAction: TextInputAction.search,
            ),
          ),

          // Search Button
          if (!isMobile) ...[
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed: () => _performSearch(_searchController.text),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blue600,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
              ),
              child: Text(
                'Search',
                style: AppTextStyles.button(color: AppColors.textPrimary),
              ),
            ),
          ],
        ],
      ),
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
              onPressed: () {
                context.read<ContentBloc>().add(const ContentLoadRequested());
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 80,
            color: AppColors.textSecondary.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'Start searching',
            style: AppTextStyles.sectionTitle(color: AppColors.textPrimary),
          ),
          const SizedBox(height: 8),
          Text(
            'Find your favorite movies and shows',
            style: AppTextStyles.body(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults(
    BuildContext context,
    List<ContentModel> results,
    String query,
    bool isMobile,
  ) {
    if (results.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.search_off,
                size: 80,
                color: AppColors.textSecondary.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              Text(
                'No results found',
                style: AppTextStyles.sectionTitle(color: AppColors.textPrimary),
              ),
              const SizedBox(height: 8),
              Text(
                'Try searching with different keywords',
                style: AppTextStyles.body(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Results Header
        Padding(
          padding: ResponsiveUtils.containerPadding(context).copyWith(
            top: isMobile ? 16 : 24,
            bottom: isMobile ? 16 : 24,
          ),
          child: Text(
            'Found ${results.length} result${results.length == 1 ? '' : 's'} for "$query"',
            style: isMobile
                ? AppTextStyles.contentRowTitle()
                : AppTextStyles.contentRowTitleLarge(),
          ),
        ),

        // Results Grid
        Expanded(
          child: _buildContentGrid(context, results, isMobile),
        ),
      ],
    );
  }

  Widget _buildBrowseContent(
    BuildContext context,
    List<ContentModel> content,
    bool isMobile,
  ) {
    if (content.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Browse Header
        Padding(
          padding: ResponsiveUtils.containerPadding(context).copyWith(
            top: isMobile ? 16 : 24,
            bottom: isMobile ? 16 : 24,
          ),
          child: Text(
            'Browse All',
            style: isMobile
                ? AppTextStyles.sectionTitle()
                : AppTextStyles.sectionTitleLarge(),
          ),
        ),

        // Content Grid
        Expanded(
          child: _buildContentGrid(context, content, isMobile),
        ),
      ],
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
      padding: ResponsiveUtils.containerPadding(context),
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
