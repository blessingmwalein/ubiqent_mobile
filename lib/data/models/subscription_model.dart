import 'package:json_annotation/json_annotation.dart';
import 'package_model.dart';

part 'subscription_model.g.dart';

@JsonSerializable()
class SubscriptionModel {
  final String uuid;
  @JsonKey(name: 'account_id')
  final String accountId;
  @JsonKey(name: 'package_id')
  final String packageId;
  final String status;
  @JsonKey(name: 'billing_cycle')
  final String billingCycle;
  @JsonKey(name: 'is_trial')
  final bool isTrial;
  @JsonKey(name: 'started_at')
  final DateTime startedAt;
  @JsonKey(name: 'current_period_start')
  final DateTime currentPeriodStart;
  @JsonKey(name: 'current_period_end')
  final DateTime currentPeriodEnd;
  @JsonKey(name: 'expires_at')
  final DateTime? expiresAt;
  @JsonKey(name: 'cancelled_at')
  final DateTime? cancelledAt;
  final PackageModel? package;

  SubscriptionModel({
    required this.uuid,
    required this.accountId,
    required this.packageId,
    required this.status,
    required this.billingCycle,
    required this.isTrial,
    required this.startedAt,
    required this.currentPeriodStart,
    required this.currentPeriodEnd,
    this.expiresAt,
    this.cancelledAt,
    this.package,
  });

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) => _$SubscriptionModelFromJson(json);
  Map<String, dynamic> toJson() => _$SubscriptionModelToJson(this);

  bool get isActive => status == 'active';
  bool get isCancelled => status == 'cancelled';
  bool get isExpired => status == 'expired';
}
