// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'package_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PackageModel _$PackageModelFromJson(Map<String, dynamic> json) => PackageModel(
      uuid: json['uuid'] as String,
      key: json['key'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      priceMonthly: (json['price_monthly'] as num).toDouble(),
      priceYearly: (json['price_yearly'] as num).toDouble(),
      maxProfiles: (json['max_profiles'] as num).toInt(),
      maxDevices: (json['max_devices'] as num).toInt(),
      maxQuality: json['max_quality'] as String?,
      features: (json['features'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      isActive: json['is_active'] as bool,
      trialDays: (json['trial_days'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PackageModelToJson(PackageModel instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'key': instance.key,
      'title': instance.title,
      'description': instance.description,
      'price_monthly': instance.priceMonthly,
      'price_yearly': instance.priceYearly,
      'max_profiles': instance.maxProfiles,
      'max_devices': instance.maxDevices,
      'max_quality': instance.maxQuality,
      'features': instance.features,
      'is_active': instance.isActive,
      'trial_days': instance.trialDays,
    };
