import 'package:json_annotation/json_annotation.dart';

part 'package_model.g.dart';

@JsonSerializable()
class PackageModel {
  final String uuid;
  final String key;
  final String title;
  final String? description;
  @JsonKey(name: 'price_monthly')
  final double priceMonthly;
  @JsonKey(name: 'price_yearly')
  final double priceYearly;
  @JsonKey(name: 'max_profiles')
  final int maxProfiles;
  @JsonKey(name: 'max_devices')
  final int maxDevices;
  @JsonKey(name: 'max_quality')
  final String? maxQuality;
  final List<String>? features;
  @JsonKey(name: 'is_active')
  final bool isActive;
  @JsonKey(name: 'trial_days')
  final int? trialDays;

  PackageModel({
    required this.uuid,
    required this.key,
    required this.title,
    this.description,
    required this.priceMonthly,
    required this.priceYearly,
    required this.maxProfiles,
    required this.maxDevices,
    this.maxQuality,
    this.features,
    required this.isActive,
    this.trialDays,
  });

  factory PackageModel.fromJson(Map<String, dynamic> json) => _$PackageModelFromJson(json);
  Map<String, dynamic> toJson() => _$PackageModelToJson(this);
}
