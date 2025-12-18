import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/avatar_gradients.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../../data/models/profile_model.dart';
import '../../blocs/interests/interests_bloc.dart';
import '../../blocs/interests/interests_event.dart';
import '../../blocs/interests/interests_state.dart';
import '../../blocs/profile/profile_bloc.dart';
import '../../blocs/profile/profile_event.dart';
import '../../blocs/profile/profile_state.dart';

class CreateEditProfileScreen extends StatefulWidget {
  final ProfileModel? profile;
  final bool isEdit;

  const CreateEditProfileScreen({
    super.key,
    this.profile,
    this.isEdit = false,
  });

  @override
  State<CreateEditProfileScreen> createState() => _CreateEditProfileScreenState();
}

class _CreateEditProfileScreenState extends State<CreateEditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _avatarUrlController = TextEditingController();
  final _pinController = TextEditingController();

  int _selectedAvatarIndex = 0;
  String _selectedMaturityRating = 'all';
  bool _isKids = false;
  List<int> _selectedInterests = [];
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    
    // Load interests
    context.read<InterestsBloc>().add(InterestsLoadRequested());

    // Pre-fill form if editing
    if (widget.isEdit && widget.profile != null) {
      _nameController.text = widget.profile!.name;
      _avatarUrlController.text = widget.profile!.avatarUrl ?? '';
      _selectedMaturityRating = widget.profile!.maturityRating ?? 'all';
      _isKids = widget.profile!.isKids ?? false;
      _selectedInterests = widget.profile!.interests?.map((i) => i.id).toList() ?? [];
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _avatarUrlController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveUtils.isMobile(context);

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.profilesGradient,
        ),
        child: SafeArea(
          child: BlocListener<ProfileBloc, ProfileState>(
            listener: (context, state) {
              if (state is ProfileCreated || state is ProfileUpdated) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(widget.isEdit 
                        ? 'Profile updated successfully! ✨' 
                        : 'Profile created successfully! 🎉'),
                    backgroundColor: Colors.green,
                  ),
                );
                Navigator.of(context).pop(true);
              } else if (state is ProfileError) {
                setState(() => _isSubmitting = false);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: AppColors.error,
                  ),
                );
              }
            },
            child: Column(
              children: [
                // Header
                _buildHeader(isMobile),

                // Form
                Expanded(
                  child: SingleChildScrollView(
                    padding: ResponsiveUtils.containerPadding(context),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Avatar Selection
                          _buildAvatarSelection(isMobile),
                          SizedBox(height: isMobile ? 24 : 32),

                          // Name Input
                          _buildNameInput(isMobile),
                          SizedBox(height: isMobile ? 20 : 24),

                          // Avatar URL (Optional)
                          _buildAvatarUrlInput(isMobile),
                          SizedBox(height: isMobile ? 20 : 24),

                          // Maturity Rating
                          _buildMaturityRating(isMobile),
                          SizedBox(height: isMobile ? 20 : 24),

                          // Kids Profile Toggle
                          _buildKidsToggle(isMobile),
                          SizedBox(height: isMobile ? 20 : 24),

                          // PIN Protection
                          _buildPinInput(isMobile),
                          SizedBox(height: isMobile ? 20 : 24),

                          // Interests
                          _buildInterestsSection(isMobile),
                          SizedBox(height: isMobile ? 32 : 48),

                          // Action Buttons
                          _buildActionButtons(isMobile),
                          SizedBox(height: isMobile ? 24 : 32),
                        ],
                      ),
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

  Widget _buildHeader(bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.surfaceDark.withValues(alpha: 0.8),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, size: 20),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ShaderMask(
              shaderCallback: (bounds) => AppColors.primaryGradient.createShader(bounds),
              child: Text(
                widget.isEdit ? 'Edit Profile' : 'Create New Profile',
                style: isMobile
                    ? AppTextStyles.sectionTitle()
                    : AppTextStyles.pageTitle(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarSelection(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Choose Avatar Color',
          style: isMobile
              ? AppTextStyles.bodyLarge(color: AppColors.textPrimary)
              : AppTextStyles.sectionTitle(color: AppColors.textPrimary),
        ),
        SizedBox(height: isMobile ? 12 : 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: isMobile ? 12 : 16,
            mainAxisSpacing: isMobile ? 12 : 16,
          ),
          itemCount: AvatarGradients.gradients.length,
          itemBuilder: (context, index) {
            final isSelected = _selectedAvatarIndex == index;
            final initial = _nameController.text.isNotEmpty 
                ? _nameController.text[0].toUpperCase() 
                : '?';

            return GestureDetector(
              onTap: () => setState(() => _selectedAvatarIndex = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  gradient: AvatarGradients.getGradient(index),
                  borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
                  border: Border.all(
                    color: isSelected ? AppColors.blue400 : Colors.transparent,
                    width: 3,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColors.blue400.withValues(alpha: 0.5),
                            blurRadius: 16,
                            spreadRadius: 2,
                          ),
                        ]
                      : null,
                ),
                child: Center(
                  child: Text(
                    initial,
                    style: TextStyle(
                      fontSize: isMobile ? 32 : 40,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildNameInput(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Profile Name *',
          style: isMobile
              ? AppTextStyles.bodyLarge(color: AppColors.textPrimary)
              : AppTextStyles.sectionTitle(color: AppColors.textPrimary),
        ),
        SizedBox(height: isMobile ? 8 : 12),
        TextFormField(
          controller: _nameController,
          style: TextStyle(
            fontSize: isMobile ? 14 : 16,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: 'Enter profile name',
            hintStyle: TextStyle(color: AppColors.textSecondary),
            filled: true,
            fillColor: const Color(0xFF1E293B),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
              borderSide: BorderSide(color: AppColors.surfaceDark),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
              borderSide: BorderSide(color: AppColors.surfaceDark),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
              borderSide: BorderSide(color: AppColors.blue400, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
              borderSide: const BorderSide(color: AppColors.error),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 20,
              vertical: isMobile ? 14 : 16,
            ),
          ),
          maxLength: 50,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Profile name is required';
            }
            if (value.trim().length < 2) {
              return 'Profile name must be at least 2 characters';
            }
            return null;
          },
          onChanged: (value) => setState(() {}),
        ),
      ],
    );
  }

  Widget _buildAvatarUrlInput(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Avatar URL ',
              style: isMobile
                  ? AppTextStyles.bodyLarge(color: AppColors.textPrimary)
                  : AppTextStyles.sectionTitle(color: AppColors.textPrimary),
            ),
            Text(
              '(Optional)',
              style: AppTextStyles.body(color: AppColors.textSecondary),
            ),
          ],
        ),
        SizedBox(height: isMobile ? 8 : 12),
        TextFormField(
          controller: _avatarUrlController,
          style: TextStyle(
            fontSize: isMobile ? 14 : 16,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: 'https://example.com/avatar.png',
            hintStyle: TextStyle(color: AppColors.textSecondary),
            filled: true,
            fillColor: const Color(0xFF1E293B),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
              borderSide: BorderSide(color: AppColors.surfaceDark),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
              borderSide: BorderSide(color: AppColors.surfaceDark),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
              borderSide: BorderSide(color: AppColors.blue400, width: 2),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 20,
              vertical: isMobile ? 14 : 16,
            ),
          ),
          validator: (value) {
            if (value != null && value.isNotEmpty && !value.startsWith('http')) {
              return 'Avatar URL must be a valid URL';
            }
            return null;
          },
        ),
        SizedBox(height: isMobile ? 6 : 8),
        Text(
          'Custom profile picture URL (overrides gradient color)',
          style: TextStyle(
            fontSize: isMobile ? 11 : 13,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildMaturityRating(bool isMobile) {
    final ratings = [
      {'value': 'all', 'label': 'All Ages', 'desc': 'Everyone'},
      {'value': 'pg', 'label': 'PG', 'desc': 'Parental guidance'},
      {'value': 'pg13', 'label': 'PG-13', 'desc': '13+ content'},
      {'value': 'r', 'label': 'R', 'desc': '17+ content'},
      {'value': 'adult', 'label': 'Adult', 'desc': '18+ content'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Maturity Rating *',
          style: isMobile
              ? AppTextStyles.bodyLarge(color: AppColors.textPrimary)
              : AppTextStyles.sectionTitle(color: AppColors.textPrimary),
        ),
        SizedBox(height: isMobile ? 12 : 16),
        Wrap(
          spacing: isMobile ? 8 : 12,
          runSpacing: isMobile ? 8 : 12,
          children: ratings.map((rating) {
            final isSelected = _selectedMaturityRating == rating['value'];
            return GestureDetector(
              onTap: () => setState(() => _selectedMaturityRating = rating['value']!),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 12 : 16,
                  vertical: isMobile ? 10 : 12,
                ),
                decoration: BoxDecoration(
                  color: isSelected 
                      ? AppColors.blue600.withValues(alpha: 0.2)
                      : const Color(0xFF1E293B).withValues(alpha: 0.5),
                  border: Border.all(
                    color: isSelected ? AppColors.blue400 : AppColors.surfaceDark,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      rating['label']!,
                      style: TextStyle(
                        fontSize: isMobile ? 13 : 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      rating['desc']!,
                      style: TextStyle(
                        fontSize: isMobile ? 10 : 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildKidsToggle(bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
        border: Border.all(color: AppColors.surfaceDark),
      ),
      child: Row(
        children: [
          Checkbox(
            value: _isKids,
            onChanged: (value) => setState(() => _isKids = value ?? false),
            activeColor: AppColors.blue600,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Kids Profile',
                  style: isMobile
                      ? AppTextStyles.bodyLarge(color: AppColors.textPrimary)
                      : AppTextStyles.sectionTitle(color: AppColors.textPrimary),
                ),
                const SizedBox(height: 4),
                Text(
                  'Only show age-appropriate content for children under 12',
                  style: TextStyle(
                    fontSize: isMobile ? 11 : 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPinInput(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Profile PIN ',
              style: isMobile
                  ? AppTextStyles.bodyLarge(color: AppColors.textPrimary)
                  : AppTextStyles.sectionTitle(color: AppColors.textPrimary),
            ),
            Text(
              '(Optional)',
              style: AppTextStyles.body(color: AppColors.textSecondary),
            ),
          ],
        ),
        SizedBox(height: isMobile ? 8 : 12),
        TextFormField(
          controller: _pinController,
          style: TextStyle(
            fontSize: isMobile ? 14 : 16,
            color: AppColors.textPrimary,
          ),
          decoration: InputDecoration(
            hintText: '4-digit PIN',
            hintStyle: TextStyle(color: AppColors.textSecondary),
            filled: true,
            fillColor: const Color(0xFF1E293B),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
              borderSide: BorderSide(color: AppColors.surfaceDark),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
              borderSide: BorderSide(color: AppColors.surfaceDark),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
              borderSide: BorderSide(color: AppColors.blue400, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
              borderSide: const BorderSide(color: AppColors.error),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 20,
              vertical: isMobile ? 14 : 16,
            ),
          ),
          keyboardType: TextInputType.number,
          maxLength: 4,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          validator: (value) {
            if (value != null && value.isNotEmpty && value.length != 4) {
              return 'PIN must be exactly 4 digits';
            }
            return null;
          },
        ),
        Text(
          'Require a 4-digit PIN to access this profile',
          style: TextStyle(
            fontSize: isMobile ? 11 : 13,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildInterestsSection(bool isMobile) {
    return BlocBuilder<InterestsBloc, InterestsState>(
      builder: (context, state) {
        if (state is InterestsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is InterestsError) {
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.error.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
              border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
            ),
            child: Text(
              state.message,
              style: const TextStyle(color: AppColors.error),
            ),
          );
        }

        if (state is InterestsLoaded) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Interests ',
                    style: isMobile
                        ? AppTextStyles.bodyLarge(color: AppColors.textPrimary)
                        : AppTextStyles.sectionTitle(color: AppColors.textPrimary),
                  ),
                  Text(
                    '(Optional)',
                    style: AppTextStyles.body(color: AppColors.textSecondary),
                  ),
                ],
              ),
              SizedBox(height: isMobile ? 12 : 16),
              ...state.interests.entries.map((entry) {
                return Padding(
                  padding: EdgeInsets.only(bottom: isMobile ? 16 : 20),
                  child: Container(
                    padding: EdgeInsets.all(isMobile ? 12 : 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B).withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(AppSpacing.radius2Xl),
                      border: Border.all(color: AppColors.surfaceDark),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.key.toUpperCase(),
                          style: TextStyle(
                            fontSize: isMobile ? 13 : 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: isMobile ? 8 : 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: entry.value.map((interest) {
                            final isSelected = _selectedInterests.contains(interest.id);
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (isSelected) {
                                    _selectedInterests.remove(interest.id);
                                  } else {
                                    _selectedInterests.add(interest.id);
                                  }
                                });
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: EdgeInsets.symmetric(
                                  horizontal: isMobile ? 12 : 14,
                                  vertical: isMobile ? 8 : 10,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.blue600
                                      : const Color(0xFF1E293B),
                                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: AppColors.blue600.withValues(alpha: 0.3),
                                            blurRadius: 8,
                                          ),
                                        ]
                                      : null,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      interest.name,
                                      style: TextStyle(
                                        fontSize: isMobile ? 12 : 13,
                                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                    if (isSelected) ...[
                                      const SizedBox(width: 6),
                                      const Icon(
                                        Icons.check_circle,
                                        size: 16,
                                        color: AppColors.textPrimary,
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              if (_selectedInterests.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(top: isMobile ? 8 : 12),
                  child: Text(
                    'Selected: ${_selectedInterests.length} interest${_selectedInterests.length != 1 ? 's' : ''}',
                    style: TextStyle(
                      fontSize: isMobile ? 11 : 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildActionButtons(bool isMobile) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: _isSubmitting ? null : () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.surfaceDark,
              padding: EdgeInsets.symmetric(vertical: isMobile ? 14 : 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              ),
            ),
            child: Text(
              'Cancel',
              style: TextStyle(
                fontSize: isMobile ? 14 : 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: _isSubmitting ? null : _handleSubmit,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.blue600,
              padding: EdgeInsets.symmetric(vertical: isMobile ? 14 : 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              ),
            ),
            child: _isSubmitting
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Text(
                    widget.isEdit ? 'Save Changes' : 'Create Profile',
                    style: TextStyle(
                      fontSize: isMobile ? 14 : 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  void _handleSubmit() {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    final data = {
      'name': _nameController.text.trim(),
      'avatar': AvatarGradients.getGradientString(_selectedAvatarIndex),
      'maturity_rating': _selectedMaturityRating,
      'is_kids': _isKids,
      if (_avatarUrlController.text.isNotEmpty)
        'avatar_url': _avatarUrlController.text.trim(),
      if (_pinController.text.isNotEmpty) 'pin': _pinController.text,
      if (_selectedInterests.isNotEmpty) 'interests': _selectedInterests,
    };

    if (widget.isEdit && widget.profile != null) {
      context.read<ProfileBloc>().add(
            ProfileUpdateRequested(uuid: widget.profile!.uuid, data: data),
          );
    } else {
      context.read<ProfileBloc>().add(
            ProfileCreateRequested(
              name: data['name'] as String,
              avatarUrl: data['avatar_url'] as String?,
              maturityRating: data['maturity_rating'] as String,
              isKids: data['is_kids'] as bool,
              pin: data['pin'] as String?,
            ),
          );
    }
  }
}
