import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_state.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    // Don't trigger auth check - just use current state
    // Auth is already checked on app startup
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
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.blue600.withValues(alpha: 0.2),
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.blue400.withValues(alpha: 0.3),
                width: 1.5,
              ),
            ),
            child: const Icon(Icons.arrow_back, size: 20, color: AppColors.blue400),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Account Settings'),
      ),
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state is AuthLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (state is! AuthAuthenticated) {
            return _buildErrorState('Please log in to view your account');
          }

          final user = state.user;
          final account = state.account;

          return Column(
            children: [
              // Header
              Padding(
                padding: EdgeInsets.all(isMobile ? 16 : 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShaderMask(
                      shaderCallback: (bounds) => AppColors.primaryGradient.createShader(bounds),
                      child: Text(
                        'Account Settings',
                        style: TextStyle(
                          fontSize: isMobile ? 24 : 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Manage your account, devices, and subscription',
                      style: TextStyle(
                        fontSize: isMobile ? 12 : 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              // Tabs
              Container(
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: AppColors.surfaceDark, width: 1),
                  ),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicatorColor: AppColors.blue400,
                  indicatorWeight: 2,
                  labelColor: AppColors.blue400,
                  unselectedLabelColor: AppColors.textSecondary,
                  labelStyle: TextStyle(
                    fontSize: isMobile ? 12 : 14,
                    fontWeight: FontWeight.w600,
                  ),
                  tabs: [
                    Tab(
                      icon: Icon(Icons.person, size: isMobile ? 16 : 20),
                      text: 'Profile',
                    ),
                    Tab(
                      icon: Icon(Icons.devices, size: isMobile ? 16 : 20),
                      text: 'Devices',
                    ),
                    Tab(
                      icon: Icon(Icons.card_membership, size: isMobile ? 16 : 20),
                      text: isMobile ? 'Plan' : 'Subscription',
                    ),
                  ],
                ),
              ),

              // Tab Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildProfileTab(user, account, isMobile),
                    _buildDevicesTab(isMobile),
                    _buildSubscriptionTab(isMobile),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildProfileTab(dynamic user, dynamic account, bool isMobile) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Column(
        children: [
          // Personal Information Card
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
              ),
              borderRadius: BorderRadius.circular(isMobile ? 16 : 24),
              border: Border.all(color: AppColors.surfaceDark),
            ),
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.person,
                          color: AppColors.blue400,
                          size: isMobile ? 20 : 24,
                        ),
                        SizedBox(width: isMobile ? 8 : 12),
                        Text(
                          isMobile ? 'Profile' : 'Personal Information',
                          style: TextStyle(
                            fontSize: isMobile ? 16 : 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Edit profile feature coming soon')),
                        );
                      },
                      icon: Icon(Icons.edit, size: isMobile ? 14 : 16),
                      label: Text(isMobile ? 'Edit' : 'Edit Profile'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blue600,
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 12 : 16,
                          vertical: isMobile ? 8 : 12,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: isMobile ? 16 : 24),
                _buildInfoField('Full Name', user.name, Icons.person, isMobile),
                SizedBox(height: isMobile ? 12 : 16),
                _buildInfoField('Email Address', user.email, Icons.email, isMobile),
                if (user.phoneNumber != null) ...[
                  SizedBox(height: isMobile ? 12 : 16),
                  _buildInfoField('Phone Number', user.phoneNumber!, Icons.phone, isMobile),
                ],
                if (user.dateOfBirth != null) ...[
                  SizedBox(height: isMobile ? 12 : 16),
                  _buildInfoField(
                    'Date of Birth',
                    DateFormat('MMMM d, yyyy').format(user.dateOfBirth!),
                    Icons.calendar_today,
                    isMobile,
                  ),
                ],
                if (user.countryCode != null) ...[
                  SizedBox(height: isMobile ? 12 : 16),
                  _buildInfoField('Country', user.countryCode!, Icons.public, isMobile),
                ],
                SizedBox(height: isMobile ? 16 : 24),
                Container(
                  padding: EdgeInsets.all(isMobile ? 12 : 16),
                  decoration: BoxDecoration(
                    color: AppColors.blue600.withValues(alpha: 0.1),
                    border: Border.all(color: AppColors.blue400.withValues(alpha: 0.3)),
                    borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.shield,
                        color: AppColors.blue400,
                        size: isMobile ? 16 : 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          isMobile
                              ? 'Your information is secure and encrypted'
                              : 'Your personal information is secure and encrypted. Contact support to update your details.',
                          style: TextStyle(
                            fontSize: isMobile ? 11 : 13,
                            color: AppColors.blue400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: isMobile ? 16 : 24),

          // Account Details Card
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
              ),
              borderRadius: BorderRadius.circular(isMobile ? 16 : 24),
              border: Border.all(color: AppColors.surfaceDark),
            ),
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Account Details',
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: isMobile ? 16 : 24),
                _buildDetailRow(
                  'Account Status',
                  _buildStatusBadge(account?.status ?? 'inactive'),
                  isMobile,
                ),
                SizedBox(height: isMobile ? 12 : 16),
                _buildDetailRow(
                  'Member Since',
                  user.createdAt != null
                      ? DateFormat('MMMM yyyy').format(user.createdAt!)
                      : 'N/A',
                  isMobile,
                ),
                if (account?.uuid != null && !isMobile) ...[
                  SizedBox(height: isMobile ? 12 : 16),
                  _buildDetailRow('Account ID', account?.uuid ?? 'N/A', isMobile),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDevicesTab(bool isMobile) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          ),
          borderRadius: BorderRadius.circular(isMobile ? 16 : 24),
          border: Border.all(color: AppColors.surfaceDark),
        ),
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Manage Devices',
              style: TextStyle(
                fontSize: isMobile ? 16 : 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'View and manage devices that have access to your account',
              style: TextStyle(
                fontSize: isMobile ? 11 : 13,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  Icon(
                    Icons.devices,
                    size: isMobile ? 48 : 64,
                    color: AppColors.textSecondary.withValues(alpha: 0.5),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Devices feature coming soon',
                    style: TextStyle(
                      fontSize: isMobile ? 14 : 16,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubscriptionTab(bool isMobile) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          ),
          borderRadius: BorderRadius.circular(isMobile ? 16 : 24),
          border: Border.all(color: AppColors.surfaceDark),
        ),
        padding: EdgeInsets.all(isMobile ? 24 : 48),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.card_membership,
                size: isMobile ? 48 : 64,
                color: AppColors.textSecondary.withValues(alpha: 0.5),
              ),
              const SizedBox(height: 16),
              Text(
                'No Active Subscription',
                style: TextStyle(
                  fontSize: isMobile ? 18 : 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Subscribe to unlock unlimited streaming',
                style: TextStyle(
                  fontSize: isMobile ? 12 : 14,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Pricing page coming soon')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 24 : 32,
                    vertical: isMobile ? 12 : 16,
                  ),
                  backgroundColor: AppColors.blue600,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                ),
                child: Text(
                  'View Plans',
                  style: TextStyle(
                    fontSize: isMobile ? 14 : 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoField(String label, String value, IconData icon, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isMobile ? 11 : 13,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
        SizedBox(height: isMobile ? 6 : 8),
        Container(
          padding: EdgeInsets.all(isMobile ? 12 : 14),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
            border: Border.all(color: AppColors.surfaceDark),
          ),
          child: Row(
            children: [
              Icon(icon, color: AppColors.textSecondary, size: isMobile ? 16 : 20),
              SizedBox(width: isMobile ? 8 : 12),
              Expanded(
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: isMobile ? 13 : 15,
                    color: AppColors.textPrimary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, dynamic value, bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 12 : 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(isMobile ? 12 : 16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isMobile ? 12 : 14,
              color: AppColors.textSecondary,
            ),
          ),
          value is Widget
              ? value
              : Text(
                  value.toString(),
                  style: TextStyle(
                    fontSize: isMobile ? 12 : 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;
    Color borderColor;

    switch (status.toLowerCase()) {
      case 'active':
        bgColor = Colors.green.withValues(alpha: 0.2);
        textColor = Colors.green;
        borderColor = Colors.green.withValues(alpha: 0.3);
        break;
      case 'trial':
        bgColor = Colors.blue.withValues(alpha: 0.2);
        textColor = Colors.blue;
        borderColor = Colors.blue.withValues(alpha: 0.3);
        break;
      case 'cancelled':
        bgColor = Colors.red.withValues(alpha: 0.2);
        textColor = Colors.red;
        borderColor = Colors.red.withValues(alpha: 0.3);
        break;
      default:
        bgColor = Colors.grey.withValues(alpha: 0.2);
        textColor = Colors.grey;
        borderColor = Colors.grey.withValues(alpha: 0.3);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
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
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
