import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_state.dart';
import '../../blocs/device/device_bloc.dart';
import '../../blocs/device/device_event.dart';
import '../../blocs/device/device_state.dart';
import '../../blocs/subscription/subscription_bloc.dart';
import '../../blocs/subscription/subscription_event.dart';
import '../../blocs/subscription/subscription_state.dart';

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
    // Load devices and subscription data
    context.read<DeviceBloc>().add(DeviceLoadRequested());
    context.read<SubscriptionBloc>().add(SubscriptionLoadRequested());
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
    return BlocBuilder<DeviceBloc, DeviceState>(
      builder: (context, state) {
        if (state is DeviceLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        if (state is DeviceError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: AppColors.error),
                const SizedBox(height: 16),
                Text(state.message, style: const TextStyle(color: AppColors.textPrimary)),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => context.read<DeviceBloc>().add(DeviceLoadRequested()),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (state is DeviceLoaded) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Container(
                  padding: EdgeInsets.all(isMobile ? 16 : 20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                    ),
                    borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
                    border: Border.all(color: AppColors.surfaceDark),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.devices, color: AppColors.blue400, size: isMobile ? 24 : 28),
                      SizedBox(width: isMobile ? 12 : 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Manage Devices',
                              style: TextStyle(
                                fontSize: isMobile ? 18 : 22,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${state.devices.length} device(s) connected',
                              style: TextStyle(
                                fontSize: isMobile ? 12 : 14,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: isMobile ? 16 : 24),

                // Devices List
                if (state.devices.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(48),
                      child: Column(
                        children: [
                          Icon(
                            Icons.devices_other,
                            size: isMobile ? 48 : 64,
                            color: AppColors.textSecondary.withValues(alpha: 0.5),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No devices found',
                            style: TextStyle(
                              fontSize: isMobile ? 16 : 18,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  ...state.devices.map((device) => _buildDeviceCard(device, isMobile)),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildDeviceCard(dynamic device, bool isMobile) {
    final isCurrent = device.isCurrent ?? false;
    final lastUsed = device.lastUsedAt != null
        ? DateFormat('MMM d, yyyy \'at\' h:mm a').format(device.lastUsedAt!)
        : 'Never';

    return Container(
      margin: EdgeInsets.only(bottom: isMobile ? 12 : 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
        ),
        borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
        border: Border.all(
          color: isCurrent ? AppColors.blue400.withValues(alpha: 0.5) : AppColors.surfaceDark,
          width: isCurrent ? 2 : 1,
        ),
      ),
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.blue600.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _getDeviceIcon(device.deviceType),
                  color: AppColors.blue400,
                  size: isMobile ? 24 : 28,
                ),
              ),
              SizedBox(width: isMobile ? 12 : 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            device.deviceName ?? 'Unknown Device',
                            style: TextStyle(
                              fontSize: isMobile ? 16 : 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        if (isCurrent)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.blue600,
                              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                            ),
                            child: const Text(
                              'CURRENT',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${device.os ?? 'Unknown'} • ${device.browser ?? 'Unknown'}',
                      style: TextStyle(
                        fontSize: isMobile ? 12 : 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 12 : 16),
          Row(
            children: [
              Expanded(
                child: _buildDeviceInfo('IP Address', device.ipAddress ?? 'N/A', isMobile),
              ),
              SizedBox(width: isMobile ? 12 : 16),
              Expanded(
                child: _buildDeviceInfo('Last Used', lastUsed, isMobile),
              ),
            ],
          ),
          if (!isCurrent) ...[
            SizedBox(height: isMobile ? 12 : 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  _showRemoveDeviceDialog(context, device);
                },
                icon: const Icon(Icons.delete_outline, size: 18),
                label: const Text('Remove Device'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.error,
                  side: const BorderSide(color: AppColors.error),
                  padding: EdgeInsets.symmetric(vertical: isMobile ? 12 : 14),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  IconData _getDeviceIcon(String? deviceType) {
    switch (deviceType?.toLowerCase()) {
      case 'mobile':
        return Icons.phone_android;
      case 'tablet':
        return Icons.tablet;
      case 'desktop':
        return Icons.computer;
      case 'tv':
        return Icons.tv;
      default:
        return Icons.devices;
    }
  }

  Widget _buildDeviceInfo(String label, String value, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isMobile ? 11 : 12,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: isMobile ? 13 : 14,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  void _showRemoveDeviceDialog(BuildContext context, dynamic device) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        ),
        title: const Text(
          'Remove Device?',
          style: TextStyle(color: AppColors.textPrimary),
        ),
        content: Text(
          'Are you sure you want to remove "${device.deviceName ?? 'this device'}"?',
          style: const TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<DeviceBloc>().add(
                    DeviceRemoveRequested(uuid: device.uuid),
                  );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }

  Widget _buildSubscriptionTab(bool isMobile) {
    return BlocBuilder<SubscriptionBloc, SubscriptionState>(
      builder: (context, state) {
        if (state is SubscriptionLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        if (state is SubscriptionError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: AppColors.error),
                const SizedBox(height: 16),
                Text(state.message, style: const TextStyle(color: AppColors.textPrimary)),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => context.read<SubscriptionBloc>().add(SubscriptionLoadRequested()),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (state is SubscriptionLoaded) {
          final subscription = state.subscription;
          final package = subscription.package;

          return SingleChildScrollView(
            padding: EdgeInsets.all(isMobile ? 16 : 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Current Plan Card
                Container(
                  padding: EdgeInsets.all(isMobile ? 20 : 28),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1E40AF), Color(0xFF7C3AED)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(isMobile ? 20 : 24),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.blue600.withValues(alpha: 0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Current Plan',
                                style: TextStyle(
                                  fontSize: isMobile ? 14 : 16,
                                  color: Colors.white.withValues(alpha: 0.9),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                package?.title ?? 'Unknown Plan',
                                style: TextStyle(
                                  fontSize: isMobile ? 24 : 32,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          _buildStatusBadge(subscription?.status ?? 'inactive'),
                        ],
                      ),
                      SizedBox(height: isMobile ? 16 : 20),
                      if (package != null && subscription != null) ...[
                        Text(
                          subscription.billingCycle == 'monthly'
                              ? '\$${package.priceMonthly.toStringAsFixed(2)}/month'
                              : '\$${package.priceYearly.toStringAsFixed(2)}/year',
                          style: TextStyle(
                            fontSize: isMobile ? 20 : 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          subscription.isTrial ? 'Trial Period' : 'Billed ${subscription.billingCycle}',
                          style: TextStyle(
                            fontSize: isMobile ? 12 : 14,
                            color: Colors.white.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                SizedBox(height: isMobile ? 20 : 24),

                // Subscription Details
                Container(
                  padding: EdgeInsets.all(isMobile ? 16 : 20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                    ),
                    borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
                    border: Border.all(color: AppColors.surfaceDark),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Subscription Details',
                        style: TextStyle(
                          fontSize: isMobile ? 16 : 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      SizedBox(height: isMobile ? 16 : 20),
                      if (subscription != null) ...[
                        _buildDetailRow(
                          'Started',
                          DateFormat('MMM d, yyyy').format(subscription.startedAt),
                          isMobile,
                        ),
                        SizedBox(height: isMobile ? 12 : 16),
                        _buildDetailRow(
                          'Current Period',
                          '${DateFormat('MMM d').format(subscription.currentPeriodStart)} - ${DateFormat('MMM d, yyyy').format(subscription.currentPeriodEnd)}',
                          isMobile,
                        ),
                        if (subscription.expiresAt != null) ...[
                          SizedBox(height: isMobile ? 12 : 16),
                          _buildDetailRow(
                            'Expires',
                            DateFormat('MMM d, yyyy').format(subscription.expiresAt!),
                            isMobile,
                          ),
                        ],
                        if (subscription.cancelledAt != null) ...[
                          SizedBox(height: isMobile ? 12 : 16),
                          _buildDetailRow(
                            'Cancelled',
                            DateFormat('MMM d, yyyy').format(subscription.cancelledAt!),
                            isMobile,
                          ),
                        ],
                      ],
                    ],
                  ),
                ),
                SizedBox(height: isMobile ? 20 : 24),

                // Plan Features
                if (package != null && package.features != null && package.features!.isNotEmpty)
                  Container(
                    padding: EdgeInsets.all(isMobile ? 16 : 20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                      ),
                      borderRadius: BorderRadius.circular(isMobile ? 16 : 20),
                      border: Border.all(color: AppColors.surfaceDark),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Plan Features',
                          style: TextStyle(
                            fontSize: isMobile ? 16 : 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: isMobile ? 12 : 16),
                        ...package.features!.map((feature) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.check_circle,
                                    color: AppColors.success,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      feature,
                                      style: TextStyle(
                                        fontSize: isMobile ? 13 : 15,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )),
                      ],
                    ),
                  ),
                SizedBox(height: isMobile ? 20 : 24),

                // Action Buttons
                if (subscription != null && subscription.isActive && subscription.cancelledAt == null)
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => _showCancelSubscriptionDialog(context),
                      icon: const Icon(Icons.cancel_outlined),
                      label: const Text('Cancel Subscription'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.error,
                        side: const BorderSide(color: AppColors.error),
                        padding: EdgeInsets.symmetric(vertical: isMobile ? 14 : 16),
                      ),
                    ),
                  ),
                if (subscription != null && subscription.isCancelled)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        context.read<SubscriptionBloc>().add(SubscriptionRenewRequested());
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Renew Subscription'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blue600,
                        padding: EdgeInsets.symmetric(vertical: isMobile ? 14 : 16),
                      ),
                    ),
                  ),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  void _showCancelSubscriptionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        ),
        title: const Text(
          'Cancel Subscription?',
          style: TextStyle(color: AppColors.textPrimary),
        ),
        content: const Text(
          'Are you sure you want to cancel your subscription? You will lose access at the end of your current billing period.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Keep Subscription'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<SubscriptionBloc>().add(SubscriptionCancelRequested());
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text('Cancel Subscription'),
          ),
        ],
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
