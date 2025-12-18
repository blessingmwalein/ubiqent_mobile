// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavoriteModel _$FavoriteModelFromJson(Map<String, dynamic> json) =>
    FavoriteModel(
      id: (json['id'] as num).toInt(),
      profileId: (json['profile_id'] as num).toInt(),
      contentItemId: (json['content_item_id'] as num).toInt(),
      contentItem:
          ContentModel.fromJson(json['content_item'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$FavoriteModelToJson(FavoriteModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'profile_id': instance.profileId,
      'content_item_id': instance.contentItemId,
      'content_item': instance.contentItem.toJson(),
      'created_at': instance.createdAt.toIso8601String(),
    };
