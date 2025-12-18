// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubscriptionModel _$SubscriptionModelFromJson(Map<String, dynamic> json) =>
    SubscriptionModel(
      uuid: json['uuid'] as String,
      accountId: json['account_id'] as String,
      packageId: json['package_id'] as String,
      status: json['status'] as String,
      billingCycle: json['billing_cycle'] as String,
      isTrial: json['is_trial'] as bool,
      startedAt: DateTime.parse(json['started_at'] as String),
      currentPeriodStart:
          DateTime.parse(json['current_period_start'] as String),
      currentPeriodEnd: DateTime.parse(json['current_period_end'] as String),
      expiresAt: json['expires_at'] == null
          ? null
          : DateTime.parse(json['expires_at'] as String),
      cancelledAt: json['cancelled_at'] == null
          ? null
          : DateTime.parse(json['cancelled_at'] as String),
      package: json['package'] == null
          ? null
          : PackageModel.fromJson(json['package'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SubscriptionModelToJson(SubscriptionModel instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'account_id': instance.accountId,
      'package_id': instance.packageId,
      'status': instance.status,
      'billing_cycle': instance.billingCycle,
      'is_trial': instance.isTrial,
      'started_at': instance.startedAt.toIso8601String(),
      'current_period_start': instance.currentPeriodStart.toIso8601String(),
      'current_period_end': instance.currentPeriodEnd.toIso8601String(),
      'expires_at': instance.expiresAt?.toIso8601String(),
      'cancelled_at': instance.cancelledAt?.toIso8601String(),
      'package': instance.package,
    };
