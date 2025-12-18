import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable(explicitToJson: true)
class UserModel {
  final int id;
  @JsonKey(name: 'uuid')
  final String? uuid;
  final String name;
  final String email;
  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;
  @JsonKey(name: 'date_of_birth')
  final DateTime? dateOfBirth;
  @JsonKey(name: 'phone_number')
  final String? phoneNumber;
  @JsonKey(name: 'country_code')
  final String? countryCode;
  @JsonKey(name: 'onboarding_completed')
  final bool? onboardingCompleted;
  @JsonKey(name: 'trial_ends_at')
  final DateTime? trialEndsAt;
  @JsonKey(name: 'role')
  final String? role;
  @JsonKey(name: 'email_verified_at')
  final DateTime? emailVerifiedAt;
  @JsonKey(name: 'social_provider')
  final String? socialProvider;
  @JsonKey(name: 'social_provider_id')
  final String? socialProviderId;
  @JsonKey(name: 'two_factor_confirmed_at')
  final DateTime? twoFactorConfirmedAt;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  UserModel({
    required this.id,
    this.uuid,
    required this.name,
    required this.email,
    this.avatarUrl,
    this.dateOfBirth,
    this.phoneNumber,
    this.countryCode,
    this.onboardingCompleted,
    this.trialEndsAt,
    this.role,
    this.emailVerifiedAt,
    this.socialProvider,
    this.socialProviderId,
    this.twoFactorConfirmedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  bool get isAdmin => role == 'admin';
  bool get isProvider => role == 'provider';
  bool get isCustomer => role == 'customer';
  bool get isOnTrial => trialEndsAt != null && trialEndsAt!.isAfter(DateTime.now());
  bool get hasCompletedOnboarding => onboardingCompleted ?? false;
}
