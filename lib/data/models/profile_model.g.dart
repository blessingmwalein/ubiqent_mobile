// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) => ProfileModel(
      id: (json['id'] as num?)?.toInt(),
      uuid: json['uuid'] as String,
      accountId: ProfileModel._accountIdFromJson(json['account_id']),
      name: json['name'] as String,
      avatarUrl: json['avatar_url'] as String?,
      maturityRating: json['maturity_rating'] as String?,
      isPrimary: json['is_primary'] as bool?,
      isKids: json['is_kids'] as bool?,
      pinEnabled: json['pin_enabled'] as bool?,
      interests: (json['interests'] as List<dynamic>?)
          ?.map((e) => InterestModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$ProfileModelToJson(ProfileModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'uuid': instance.uuid,
      'account_id': instance.accountId,
      'name': instance.name,
      'avatar_url': instance.avatarUrl,
      'maturity_rating': instance.maturityRating,
      'is_primary': instance.isPrimary,
      'is_kids': instance.isKids,
      'pin_enabled': instance.pinEnabled,
      'interests': instance.interests?.map((e) => e.toJson()).toList(),
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
