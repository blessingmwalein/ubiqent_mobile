import 'package:json_annotation/json_annotation.dart';

part 'device_model.g.dart';

@JsonSerializable()
class DeviceModel {
  final String uuid;
  @JsonKey(name: 'account_id')
  final String accountId;
  @JsonKey(name: 'device_name')
  final String deviceName;
  @JsonKey(name: 'device_type')
  final String deviceType;
  @JsonKey(name: 'device_id')
  final String deviceId;
  @JsonKey(name: 'os_name')
  final String? osName;
  @JsonKey(name: 'os_version')
  final String? osVersion;
  @JsonKey(name: 'browser_name')
  final String? browserName;
  @JsonKey(name: 'ip_address')
  final String? ipAddress;
  @JsonKey(name: 'is_current')
  final bool? isCurrent;
  @JsonKey(name: 'is_verified')
  final bool isVerified;
  @JsonKey(name: 'last_used_at')
  final DateTime? lastUsedAt;
  @JsonKey(name: 'last_active_at')
  final DateTime? lastActiveAt;
  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  DeviceModel({
    required this.uuid,
    required this.accountId,
    required this.deviceName,
    required this.deviceType,
    required this.deviceId,
    this.osName,
    this.osVersion,
    this.browserName,
    this.ipAddress,
    this.isCurrent,
    required this.isVerified,
    this.lastUsedAt,
    this.lastActiveAt,
    required this.createdAt,
  });

  factory DeviceModel.fromJson(Map<String, dynamic> json) => _$DeviceModelFromJson(json);
  Map<String, dynamic> toJson() => _$DeviceModelToJson(this);
}
