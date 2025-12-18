import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_event.dart';
import '../../blocs/profile/profile_bloc.dart';
import '../../blocs/profile/profile_state.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.backgroundDark,
      child: SafeArea(
        child: Column(
          children: [
            _buildProfileHeader(context),
            const Divider(color: AppColors.surfaceDark, height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  _buildSectionHeader('MAIN'),
                  _buildDrawerItem(
                    context,
                    icon: Icons.home,
                    title: 'Home',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushReplacementNamed(context, '/home');
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    icon: Icons.movie,
                    title: 'Movies',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/movies');
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    icon: Icons.tv,
                    title: 'TV Shows',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/shows');
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    icon: Icons.search,
                    title: 'Search',
                    onTap: () {
                      Navigator.pop(context);
                      // Navigate to search tab
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    icon: Icons.favorite,
                    title: 'My List',
                    onTap: () {
                      Navigator.pop(context);
                      // Navigate to library tab
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildSectionHeader('MORE'),
                  _buildDrawerItem(
                    context,
                    icon: Icons.emoji_emotions,
                    title: 'Skits',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/skits');
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    icon: Icons.favorite_border,
                    title: 'Afrimations',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/afrimations');
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    icon: Icons.home_work,
                    title: 'Real Estate',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/real-estate');
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    icon: Icons.person,
                    title: 'Manage Profiles',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/profile-management');
                    },
                  ),
                ],
              ),
            ),
            const Divider(color: AppColors.surfaceDark, height: 1),
            _buildSignOutButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        if (state is ProfileLoaded && state.currentProfile != null) {
          final profile = state.currentProfile!;
          return Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [AppColors.blue600, AppColors.purple600],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      profile.name[0].toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Watching as',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        profile.name,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.swap_horiz, color: AppColors.blue400),
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/profile-selection');
                  },
                ),
              ],
            ),
          );
        }
        return Container(
          padding: const EdgeInsets.all(16),
          child: const Text(
            'Menu',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textSecondary),
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.normal,
        ),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      onTap: onTap,
    );
  }

  Widget _buildSignOutButton(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.logout, color: AppColors.error),
      title: const Text(
        'Sign Out',
        style: TextStyle(
          color: AppColors.error,
          fontWeight: FontWeight.w600,
        ),
      ),
      onTap: () async {
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: AppColors.surfaceDark,
            title: const Text(
              'Sign Out',
              style: TextStyle(color: AppColors.textPrimary),
            ),
            content: const Text(
              'Are you sure you want to sign out?',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.error,
                ),
                child: const Text('Sign Out'),
              ),
            ],
          ),
        );

        if (confirmed == true && context.mounted) {
          context.read<AuthBloc>().add(AuthLogoutRequested());
          Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
        }
      },
    );
  }
}
