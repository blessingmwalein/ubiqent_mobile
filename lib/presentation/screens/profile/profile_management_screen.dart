import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../blocs/profile/profile_bloc.dart';
import '../../blocs/profile/profile_event.dart';
import '../../blocs/profile/profile_state.dart';
import 'create_edit_profile_screen.dart';

class ProfileManagementScreen extends StatefulWidget {
  const ProfileManagementScreen({super.key});

  @override
  State<ProfileManagementScreen> createState() =>
      _ProfileManagementScreenState();
}

class _ProfileManagementScreenState extends State<ProfileManagementScreen> {
  String? _profileToDelete;

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(ProfileLoadRequested());
  }

  void _showPinDialog(BuildContext context, dynamic profile) {
    final pinController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        ),
        title: Text(
          'Enter PIN for ${profile.name}',
          style: const TextStyle(color: AppColors.textPrimary),
        ),
        content: TextField(
          controller: pinController,
          keyboardType: TextInputType.number,
          obscureText: true,
          maxLength: 4,
          style: const TextStyle(color: AppColors.textPrimary),
          decoration: const InputDecoration(
            hintText: 'Enter 4-digit PIN',
            hintStyle: TextStyle(color: AppColors.textSecondary),
            counterText: '',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<ProfileBloc>().add(
                    ProfileSwitchRequested(
                      uuid: profile.uuid,
                      pin: pinController.text,
                    ),
                  );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.blue600,
            ),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveUtils.isMobile(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surfaceDark.withValues(alpha: 0.8),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.arrow_back, size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ProfileSwitched) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Switched to ${state.profile.name}'),
                backgroundColor: Colors.green,
                duration: const Duration(seconds: 1),
              ),
            );
            context.read<ProfileBloc>().add(ProfileLoadRequested());
            Navigator.pop(context);
          } else if (state is ProfileDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Profile deleted successfully! 🗑️'),
                backgroundColor: Colors.green,
              ),
            );
            setState(() => _profileToDelete = null);
            context.read<ProfileBloc>().add(ProfileLoadRequested());
          } else if (state is ProfileError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
            context.read<ProfileBloc>().add(ProfileLoadRequested());
          }
        },
        builder: (context, state) {
          if (state is ProfileLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (state is ProfileError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline,
                      size: 64, color: AppColors.error),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: const TextStyle(color: AppColors.textPrimary),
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
          }

          if (state is ProfileLoaded) {
            return Container(
              decoration: const BoxDecoration(
                gradient: AppColors.profilesGradient,
              ),
              child: SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: ResponsiveUtils.isDesktop(context) ? 1280 : double.infinity,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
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
                                      profile: profile,
                                      isKids: profile.isKids ?? false,
                                      isCurrent: state.currentProfile?.uuid == profile.uuid,
                                      isMobile: isMobile,
                                      onEdit: () async {
                                        final result = await Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (_) => CreateEditProfileScreen(
                                              profile: profile,
                                              isEdit: true,
                                            ),
                                          ),
                                        );
                                        if (result == true && context.mounted) {
                                          context.read<ProfileBloc>().add(ProfileLoadRequested());
                                        }
                                      },
                                      onDelete: () {
                                        setState(() => _profileToDelete = profile.uuid);
                                      },
                                    );
                                  }),
                                  
                                  // Add Profile Button
                                  if (state.profiles.length < 4)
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
                              Navigator.pop(context);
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
                              'Done',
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
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
      bottomSheet: _profileToDelete != null ? _buildDeleteDialog() : null,
    );
  }

  Widget _buildProfileCard({
    required BuildContext context,
    required dynamic profile,
    required bool isKids,
    required bool isCurrent,
    required bool isMobile,
    required VoidCallback onEdit,
    required VoidCallback onDelete,
  }) {
    final name = profile.name;
    final cardSize = isMobile ? 96.0 : (ResponsiveUtils.isDesktop(context) ? 144.0 : 128.0);
    final initial = name.isNotEmpty ? name[0].toUpperCase() : '?';

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Stack(
        children: [
          GestureDetector(
            onTap: () {
              // Switch to this profile
              if (profile.pinEnabled == true) {
                _showPinDialog(context, profile);
              } else {
                context.read<ProfileBloc>().add(
                      ProfileSwitchRequested(uuid: profile.uuid),
                    );
              }
            },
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
                  gradient: const LinearGradient(
                    colors: [AppColors.blue600, AppColors.purple600],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  border: isCurrent ? Border.all(
                    color: AppColors.blue400,
                    width: 3,
                  ) : null,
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
                    // Avatar Initial
                    ClipRRect(
                      borderRadius: BorderRadius.circular(
                        isMobile ? AppSpacing.radius2Xl : AppSpacing.radius3Xl,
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

                    // Current Badge
                    if (isCurrent)
                      Positioned(
                        bottom: 8,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.blue400,
                              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.3),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Text(
                              'CURRENT',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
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

          // Edit and Delete Buttons
          Positioned(
            top: 0,
            right: 0,
            child: Row(
              children: [
                // Edit Button
                GestureDetector(
                  onTap: onEdit,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.blue600,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.edit,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Delete Button
                GestureDetector(
                  onTap: onDelete,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.delete,
                      size: 16,
                      color: Colors.white,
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

  Widget _buildAddProfileCard({
    required BuildContext context,
    required bool isMobile,
  }) {
    final cardSize = isMobile ? 96.0 : (ResponsiveUtils.isDesktop(context) ? 144.0 : 128.0);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () async {
          final result = await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const CreateEditProfileScreen(),
            ),
          );
          if (result == true && context.mounted) {
            context.read<ProfileBloc>().add(ProfileLoadRequested());
          }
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

  Widget _buildDeleteDialog() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
      ),
      padding: const EdgeInsets.all(24),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.delete_outline,
                size: 32,
                color: AppColors.error,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Delete Profile?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'This action cannot be undone.',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() => _profileToDelete = null);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.surfaceDark,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (_profileToDelete != null) {
                        context.read<ProfileBloc>().add(
                              ProfileDeleteRequested(uuid: _profileToDelete!),
                            );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.error,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                      ),
                    ),
                    child: const Text(
                      'Delete',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
