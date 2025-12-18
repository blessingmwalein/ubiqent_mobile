// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'season_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SeasonModel _$SeasonModelFromJson(Map<String, dynamic> json) => SeasonModel(
      uuid: json['uuid'] as String,
      showId: json['show_id'] as String,
      seasonNumber: (json['season_number'] as num).toInt(),
      episodeCount: (json['episode_count'] as num).toInt(),
      episodes: (json['episodes'] as List<dynamic>?)
          ?.map((e) => EpisodeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SeasonModelToJson(SeasonModel instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'show_id': instance.showId,
      'season_number': instance.seasonNumber,
      'episode_count': instance.episodeCount,
      'episodes': instance.episodes,
    };
