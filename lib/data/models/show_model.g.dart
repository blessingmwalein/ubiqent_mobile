// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'show_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShowModel _$ShowModelFromJson(Map<String, dynamic> json) => ShowModel(
      uuid: json['uuid'] as String,
      contentItemId: json['content_item_id'] as String,
      totalSeasons: (json['total_seasons'] as num).toInt(),
      totalEpisodes: (json['total_episodes'] as num).toInt(),
      status: json['status'] as String,
      seasons: (json['seasons'] as List<dynamic>?)
          ?.map((e) => SeasonModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ShowModelToJson(ShowModel instance) => <String, dynamic>{
      'uuid': instance.uuid,
      'content_item_id': instance.contentItemId,
      'total_seasons': instance.totalSeasons,
      'total_episodes': instance.totalEpisodes,
      'status': instance.status,
      'seasons': instance.seasons,
    };
