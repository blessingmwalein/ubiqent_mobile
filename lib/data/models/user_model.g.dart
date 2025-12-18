// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
      id: (json['id'] as num).toInt(),
      uuid: json['uuid'] as String?,
      name: json['name'] as String,
      email: json['email'] as String,
      avatarUrl: json['avatar_url'] as String?,
      dateOfBirth: json['date_of_birth'] == null
          ? null
          : DateTime.parse(json['date_of_birth'] as String),
      phoneNumber: json['phone_number'] as String?,
      countryCode: json['country_code'] as String?,
      onboardingCompleted: json['onboarding_completed'] as bool?,
      trialEndsAt: json['trial_ends_at'] == null
          ? null
          : DateTime.parse(json['trial_ends_at'] as String),
      role: json['role'] as String?,
      emailVerifiedAt: json['email_verified_at'] == null
          ? null
          : DateTime.parse(json['email_verified_at'] as String),
      socialProvider: json['social_provider'] as String?,
      socialProviderId: json['social_provider_id'] as String?,
      twoFactorConfirmedAt: json['two_factor_confirmed_at'] == null
          ? null
          : DateTime.parse(json['two_factor_confirmed_at'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
      'id': instance.id,
      'uuid': instance.uuid,
      'name': instance.name,
      'email': instance.email,
      'avatar_url': instance.avatarUrl,
      'date_of_birth': instance.dateOfBirth?.toIso8601String(),
      'phone_number': instance.phoneNumber,
      'country_code': instance.countryCode,
      'onboarding_completed': instance.onboardingCompleted,
      'trial_ends_at': instance.trialEndsAt?.toIso8601String(),
      'role': instance.role,
      'email_verified_at': instance.emailVerifiedAt?.toIso8601String(),
      'social_provider': instance.socialProvider,
      'social_provider_id': instance.socialProviderId,
      'two_factor_confirmed_at':
          instance.twoFactorConfirmedAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
