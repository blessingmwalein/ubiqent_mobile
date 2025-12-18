// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthResponseModel _$AuthResponseModelFromJson(Map<String, dynamic> json) =>
    AuthResponseModel(
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : AuthDataModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuthResponseModelToJson(AuthResponseModel instance) =>
    <String, dynamic>{
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

AuthDataModel _$AuthDataModelFromJson(Map<String, dynamic> json) =>
    AuthDataModel(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      account:
          AccountDataModel.fromJson(json['account'] as Map<String, dynamic>),
      device: json['device'] == null
          ? null
          : DeviceModel.fromJson(json['device'] as Map<String, dynamic>),
      token: json['token'] as String,
    );

Map<String, dynamic> _$AuthDataModelToJson(AuthDataModel instance) =>
    <String, dynamic>{
      'user': instance.user.toJson(),
      'account': instance.account.toJson(),
      'device': instance.device?.toJson(),
      'token': instance.token,
    };

AccountDataModel _$AccountDataModelFromJson(Map<String, dynamic> json) =>
    AccountDataModel(
      id: AccountDataModel._idFromJson(json['id']),
      uuid: json['uuid'] as String?,
      userId: (json['user_id'] as num?)?.toInt(),
      packageId: (json['package_id'] as num?)?.toInt(),
      accountName: json['account_name'] as String?,
      status: json['status'] as String,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      profiles: (json['profiles'] as List<dynamic>?)
          ?.map((e) => ProfileDataModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      subscription: json['subscription'] == null
          ? null
          : SubscriptionDataModel.fromJson(
              json['subscription'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountDataModelToJson(AccountDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'uuid': instance.uuid,
      'user_id': instance.userId,
      'package_id': instance.packageId,
      'account_name': instance.accountName,
      'status': instance.status,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'profiles': instance.profiles?.map((e) => e.toJson()).toList(),
      'subscription': instance.subscription?.toJson(),
    };

SubscriptionDataModel _$SubscriptionDataModelFromJson(
        Map<String, dynamic> json) =>
    SubscriptionDataModel(
      id: (json['id'] as num).toInt(),
      uuid: json['uuid'] as String,
      accountId: (json['account_id'] as num).toInt(),
      packageId: (json['package_id'] as num).toInt(),
      provider: json['provider'] as String,
      providerSubscriptionId: json['provider_subscription_id'] as String?,
      status: json['status'] as String,
      billingCycle: json['billing_cycle'] as String,
      isTrial: json['is_trial'] as bool,
      startedAt: json['started_at'] == null
          ? null
          : DateTime.parse(json['started_at'] as String),
      currentPeriodStart: json['current_period_start'] == null
          ? null
          : DateTime.parse(json['current_period_start'] as String),
      currentPeriodEnd: json['current_period_end'] == null
          ? null
          : DateTime.parse(json['current_period_end'] as String),
      expiresAt: json['expires_at'] == null
          ? null
          : DateTime.parse(json['expires_at'] as String),
      cancelledAt: json['cancelled_at'] == null
          ? null
          : DateTime.parse(json['cancelled_at'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$SubscriptionDataModelToJson(
        SubscriptionDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'uuid': instance.uuid,
      'account_id': instance.accountId,
      'package_id': instance.packageId,
      'provider': instance.provider,
      'provider_subscription_id': instance.providerSubscriptionId,
      'status': instance.status,
      'billing_cycle': instance.billingCycle,
      'is_trial': instance.isTrial,
      'started_at': instance.startedAt?.toIso8601String(),
      'current_period_start': instance.currentPeriodStart?.toIso8601String(),
      'current_period_end': instance.currentPeriodEnd?.toIso8601String(),
      'expires_at': instance.expiresAt?.toIso8601String(),
      'cancelled_at': instance.cancelledAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

ProfileDataModel _$ProfileDataModelFromJson(Map<String, dynamic> json) =>
    ProfileDataModel(
      id: (json['id'] as num).toInt(),
      uuid: json['uuid'] as String,
      accountId: (json['account_id'] as num).toInt(),
      name: json['name'] as String,
      avatarUrl: json['avatar_url'] as String?,
      maturityRating: json['maturity_rating'] as String?,
      isKids: json['is_kids'] as bool?,
      isPrimary: json['is_primary'] as bool?,
      pinEnabled: json['pin_enabled'] as bool?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$ProfileDataModelToJson(ProfileDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'uuid': instance.uuid,
      'account_id': instance.accountId,
      'name': instance.name,
      'avatar_url': instance.avatarUrl,
      'maturity_rating': instance.maturityRating,
      'is_kids': instance.isKids,
      'is_primary': instance.isPrimary,
      'pin_enabled': instance.pinEnabled,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) => LoginRequest(
      email: json['email'] as String,
      password: json['password'] as String,
      deviceName: json['device_name'] as String?,
    );

Map<String, dynamic> _$LoginRequestToJson(LoginRequest instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'device_name': instance.deviceName,
    };

RegisterRequest _$RegisterRequestFromJson(Map<String, dynamic> json) =>
    RegisterRequest(
      name: json['name'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      passwordConfirmation: json['password_confirmation'] as String,
      deviceName: json['device_name'] as String?,
    );

Map<String, dynamic> _$RegisterRequestToJson(RegisterRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'password': instance.password,
      'password_confirmation': instance.passwordConfirmation,
      'device_name': instance.deviceName,
    };

SocialLoginRequest _$SocialLoginRequestFromJson(Map<String, dynamic> json) =>
    SocialLoginRequest(
      provider: json['provider'] as String,
      accessToken: json['access_token'] as String,
      deviceName: json['device_name'] as String?,
    );

Map<String, dynamic> _$SocialLoginRequestToJson(SocialLoginRequest instance) =>
    <String, dynamic>{
      'provider': instance.provider,
      'access_token': instance.accessToken,
      'device_name': instance.deviceName,
    };
