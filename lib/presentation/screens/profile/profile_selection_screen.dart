import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../blocs/profile/profile_bloc.dart';
import '../../blocs/profile/profile_event.dart';
import '../../blocs/profile/profile_state.dart';
import '../home/home_screen.dart';

class ProfileSelectionScreen extends StatefulWidget {
  const ProfileSelectionScreen({super.key});

  @override
  State<ProfileSelectionScreen> createState() => _ProfileSelectionScreenState();
}

class _ProfileSelectionScreenState extends State<ProfileSelectionScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(ProfileLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.profilesGradient,
        ),
        child: BlocConsumer<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state is ProfileSwitched) {
              // Show success message
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Switched to ${state.profile.name}'),
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 1),
                ),
              );
              
              // Reload profiles to update current profile
              context.read<ProfileBloc>().add(ProfileLoadRequested());
              
              // Navigate to home screen
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const HomeScreen()),
                (route) => false,
              );
            } else if (state is ProfileError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
              
              // Reload profiles after error
              context.read<ProfileBloc>().add(ProfileLoadRequested());
            }
          },
          builder: (context, state) {
            if (state is ProfileLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              );
            }

            if (state is ProfileLoaded) {
              return _buildProfileSelection(context, state);
            }

            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.person_off_outlined,
                    size: 64,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No profiles found',
                    style: AppTextStyles.bodyLarge(color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () {
                      context.read<ProfileBloc>().add(ProfileLoadRequested());
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileSelection(BuildContext context, ProfileLoaded state) {
    final isMobile = ResponsiveUtils.isMobile(context);

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: ResponsiveUtils.isDesktop(context) ? 1280 : double.infinity,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo (optional - add if you have one)
              // const SizedBox(height: 40),
              
              // Title with gradient
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 24 : 32,
                  vertical: isMobile ? 32 : 48,
                ),
                child: ShaderMask(
                  shaderCallback: (bounds) => AppColors.primaryGradient.createShader(bounds),
                  child: Text(
                    'Who\'s Watching?',
                    style: isMobile
                        ? AppTextStyles.pageTitle()
                        : AppTextStyles.pageTitleLarge(),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              // Profiles Grid
              Expanded(
                child: SingleChildScrollView(
                  padding: ResponsiveUtils.containerPadding(context),
                  child: Center(
                    child: Wrap(
                      spacing: isMobile ? 16 : 24,
                      runSpacing: isMobile ? 24 : 32,
                      alignment: WrapAlignment.center,
                      children: [
                        // Existing profiles
                        ...state.profiles.map((profile) {
                          return _buildProfileCard(
                            context: context,
                            name: profile.name,
                            avatarUrl: profile.avatarUrl,
                            isKids: profile.isKids ?? false,
                            isMobile: isMobile,
                            onTap: () {
                              context.read<ProfileBloc>().add(
                                    ProfileSwitchRequested(uuid: profile.uuid),
                                  );
                            },
                          );
                        }),
                        
                        // Add Profile Button
                        if (state.profiles.length < 5)
                          _buildAddProfileCard(
                            context: context,
                            isMobile: isMobile,
                          ),
                      ],
                    ),
                  ),
                ),
              ),

              // Manage Profiles Button
              Padding(
                padding: EdgeInsets.all(isMobile ? 24 : 32),
                child: OutlinedButton(
                  onPressed: () {
                    // TODO: Navigate to manage profiles
                    debugPrint('Manage profiles');
                  },
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 32 : 48,
                      vertical: isMobile ? 14 : 16,
                    ),
                    side: BorderSide(
                      color: AppColors.blue700.withValues(alpha: 0.5),
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                    ),
                  ),
                  child: Text(
                    'Manage Profiles',
                    style: isMobile
                        ? AppTextStyles.button(color: AppColors.textPrimary)
                        : AppTextStyles.buttonLarge(color: AppColors.textPrimary),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard({
    required BuildContext context,
    required String name,
    String? avatarUrl,
    required bool isKids,
    required bool isMobile,
    required VoidCallback onTap,
  }) {
    final cardSize = isMobile ? 96.0 : (ResponsiveUtils.isDesktop(context) ? 144.0 : 128.0);
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Avatar Container
              Container(
                width: cardSize,
                height: cardSize,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    isMobile ? AppSpacing.radius2Xl : AppSpacing.radius3Xl,
                  ),
                  gradient: avatarUrl == null
                      ? LinearGradient(
                          colors: [
                            AppColors.blue600,
                            AppColors.purple600,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // Avatar Image or Initial
                    ClipRRect(
                      borderRadius: BorderRadius.circular(
                        isMobile ? AppSpacing.radius2Xl : AppSpacing.radius3Xl,
                      ),
                      child: avatarUrl != null
                          ? CachedNetworkImage(
                              imageUrl: avatarUrl,
                              width: cardSize,
                              height: cardSize,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      AppColors.blue600,
                                      AppColors.purple600,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    initial,
                                    style: TextStyle(
                                      fontSize: isMobile ? 48 : 60,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                              ),
                              errorWidget: (context, url, error) => Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      AppColors.blue600,
                                      AppColors.purple600,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    initial,
                                    style: TextStyle(
                                      fontSize: isMobile ? 48 : 60,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          : Center(
                              child: Text(
                                initial,
                                style: TextStyle(
                                  fontSize: isMobile ? 48 : 60,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                    ),

                    // Kids Badge
                    if (isKids)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF10B981), Color(0xFF059669)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.3),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            'KIDS',
                            style: AppTextStyles.badge(color: AppColors.textPrimary),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              SizedBox(height: isMobile ? 12 : 16),

              // Profile Name
              SizedBox(
                width: cardSize,
                child: Text(
                  name,
                  style: isMobile
                      ? AppTextStyles.body(color: AppColors.textPrimary)
                      : AppTextStyles.bodyLarge(color: AppColors.textPrimary),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddProfileCard({
    required BuildContext context,
    required bool isMobile,
  }) {
    final cardSize = isMobile ? 96.0 : (ResponsiveUtils.isDesktop(context) ? 144.0 : 128.0);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          // TODO: Navigate to create profile
          debugPrint('Add profile');
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Add Button Container
            Container(
              width: cardSize,
              height: cardSize,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(
                  isMobile ? AppSpacing.radius2Xl : AppSpacing.radius3Xl,
                ),
                border: Border.all(
                  color: AppColors.blue400.withValues(alpha: 0.5),
                  width: 2,
                  strokeAlign: BorderSide.strokeAlignInside,
                  style: BorderStyle.solid,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Icon(
                  Icons.add,
                  size: isMobile ? 48 : 60,
                  color: AppColors.blue400,
                ),
              ),
            ),

            SizedBox(height: isMobile ? 12 : 16),

            // Add Profile Text
            SizedBox(
              width: cardSize,
              child: Text(
                'Add Profile',
                style: isMobile
                    ? AppTextStyles.body(color: AppColors.textSecondary)
                    : AppTextStyles.bodyLarge(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
