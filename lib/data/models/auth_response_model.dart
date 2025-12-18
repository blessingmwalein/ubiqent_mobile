import 'package:json_annotation/json_annotation.dart';
import 'user_model.dart';
import 'device_model.dart';

part 'auth_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class AuthResponseModel {
  final String? message;
  final AuthDataModel? data;

  AuthResponseModel({
    this.message,
    this.data,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) => _$AuthResponseModelFromJson(json);
  Map<String, dynamic> toJson() => _$AuthResponseModelToJson(this);

  // Helper getters for backward compatibility
  String get accessToken => data?.token ?? '';
  String get tokenType => 'Bearer';
  UserModel? get user => data?.user;
  AccountDataModel? get account => data?.account;
  DeviceModel? get device => data?.device;
}

@JsonSerializable(explicitToJson: true)
class AuthDataModel {
  final UserModel user;
  final AccountDataModel account;
  final DeviceModel? device;
  final String token;

  AuthDataModel({
    required this.user,
    required this.account,
    this.device,
    required this.token,
  });

  factory AuthDataModel.fromJson(Map<String, dynamic> json) => _$AuthDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$AuthDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AccountDataModel {
  // Can be either int (login) or String UUID (registration)
  @JsonKey(name: 'id', fromJson: _idFromJson)
  final String id;
  @JsonKey(name: 'uuid')
  final String? uuid;
  @JsonKey(name: 'user_id')
  final int? userId;
  @JsonKey(name: 'package_id')
  final int? packageId;
  @JsonKey(name: 'account_name')
  final String? accountName;
  @JsonKey(name: 'status')
  final String status;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;
  @JsonKey(name: 'profiles')
  final List<ProfileDataModel>? profiles;
  @JsonKey(name: 'subscription')
  final SubscriptionDataModel? subscription;

  AccountDataModel({
    required this.id,
    this.uuid,
    this.userId,
    this.packageId,
    this.accountName,
    required this.status,
    this.createdAt,
    this.updatedAt,
    this.profiles,
    this.subscription,
  });

  static String _idFromJson(dynamic id) {
    if (id is int) return id.toString();
    if (id is String) return id;
    return '';
  }

  factory AccountDataModel.fromJson(Map<String, dynamic> json) => _$AccountDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$AccountDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SubscriptionDataModel {
  final int id;
  final String uuid;
  @JsonKey(name: 'account_id')
  final int accountId;
  @JsonKey(name: 'package_id')
  final int packageId;
  final String provider;
  @JsonKey(name: 'provider_subscription_id')
  final String? providerSubscriptionId;
  final String status;
  @JsonKey(name: 'billing_cycle')
  final String billingCycle;
  @JsonKey(name: 'is_trial')
  final bool isTrial;
  @JsonKey(name: 'started_at')
  final DateTime? startedAt;
  @JsonKey(name: 'current_period_start')
  final DateTime? currentPeriodStart;
  @JsonKey(name: 'current_period_end')
  final DateTime? currentPeriodEnd;
  @JsonKey(name: 'expires_at')
  final DateTime? expiresAt;
  @JsonKey(name: 'cancelled_at')
  final DateTime? cancelledAt;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  SubscriptionDataModel({
    required this.id,
    required this.uuid,
    required this.accountId,
    required this.packageId,
    required this.provider,
    this.providerSubscriptionId,
    required this.status,
    required this.billingCycle,
    required this.isTrial,
    this.startedAt,
    this.currentPeriodStart,
    this.currentPeriodEnd,
    this.expiresAt,
    this.cancelledAt,
    this.createdAt,
    this.updatedAt,
  });

  factory SubscriptionDataModel.fromJson(Map<String, dynamic> json) => _$SubscriptionDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$SubscriptionDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ProfileDataModel {
  final int id;
  final String uuid;
  @JsonKey(name: 'account_id')
  final int accountId;
  final String name;
  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;
  @JsonKey(name: 'maturity_rating')
  final String? maturityRating;
  @JsonKey(name: 'is_kids')
  final bool? isKids;
  @JsonKey(name: 'is_primary')
  final bool? isPrimary;
  @JsonKey(name: 'pin_enabled')
  final bool? pinEnabled;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  ProfileDataModel({
    required this.id,
    required this.uuid,
    required this.accountId,
    required this.name,
    this.avatarUrl,
    this.maturityRating,
    this.isKids,
    this.isPrimary,
    this.pinEnabled,
    this.createdAt,
    this.updatedAt,
  });

  factory ProfileDataModel.fromJson(Map<String, dynamic> json) => _$ProfileDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileDataModelToJson(this);
}

@JsonSerializable()
class LoginRequest {
  final String email;
  final String password;
  @JsonKey(name: 'device_name')
  final String? deviceName;

  LoginRequest({
    required this.email,
    required this.password,
    this.deviceName,
  });

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}

@JsonSerializable()
class RegisterRequest {
  final String name;
  final String email;
  final String password;
  @JsonKey(name: 'password_confirmation')
  final String passwordConfirmation;
  @JsonKey(name: 'device_name')
  final String? deviceName;

  RegisterRequest({
    required this.name,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
    this.deviceName,
  });

  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}

@JsonSerializable()
class SocialLoginRequest {
  final String provider;
  @JsonKey(name: 'access_token')
  final String accessToken;
  @JsonKey(name: 'device_name')
  final String? deviceName;

  SocialLoginRequest({
    required this.provider,
    required this.accessToken,
    this.deviceName,
  });

  Map<String, dynamic> toJson() => _$SocialLoginRequestToJson(this);
}
