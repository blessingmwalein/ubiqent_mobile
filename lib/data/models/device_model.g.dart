// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeviceModel _$DeviceModelFromJson(Map<String, dynamic> json) => DeviceModel(
      uuid: json['uuid'] as String,
      accountId: json['account_id'] as String,
      deviceName: json['device_name'] as String,
      deviceType: json['device_type'] as String,
      deviceId: json['device_id'] as String,
      osName: json['os_name'] as String?,
      osVersion: json['os_version'] as String?,
      browserName: json['browser_name'] as String?,
      ipAddress: json['ip_address'] as String?,
      isCurrent: json['is_current'] as bool?,
      isVerified: json['is_verified'] as bool,
      lastUsedAt: json['last_used_at'] == null
          ? null
          : DateTime.parse(json['last_used_at'] as String),
      lastActiveAt: json['last_active_at'] == null
          ? null
          : DateTime.parse(json['last_active_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$DeviceModelToJson(DeviceModel instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'account_id': instance.accountId,
      'device_name': instance.deviceName,
      'device_type': instance.deviceType,
      'device_id': instance.deviceId,
      'os_name': instance.osName,
      'os_version': instance.osVersion,
      'browser_name': instance.browserName,
      'ip_address': instance.ipAddress,
      'is_current': instance.isCurrent,
      'is_verified': instance.isVerified,
      'last_used_at': instance.lastUsedAt?.toIso8601String(),
      'last_active_at': instance.lastActiveAt?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
    };
