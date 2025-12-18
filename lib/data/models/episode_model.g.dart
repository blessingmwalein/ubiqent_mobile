// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'episode_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EpisodeModel _$EpisodeModelFromJson(Map<String, dynamic> json) => EpisodeModel(
      uuid: json['uuid'] as String,
      seasonId: json['season_id'] as String,
      episodeNumber: (json['episode_number'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String?,
      thumbnailUrl: json['thumbnail_url'] as String?,
      durationMinutes: (json['duration_minutes'] as num?)?.toInt(),
      airDate: json['air_date'] == null
          ? null
          : DateTime.parse(json['air_date'] as String),
      videoAssets: (json['video_assets'] as List<dynamic>?)
          ?.map((e) => VideoAssetModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      watchProgress: json['watch_progress'] == null
          ? null
          : WatchProgressModel.fromJson(
              json['watch_progress'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EpisodeModelToJson(EpisodeModel instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'season_id': instance.seasonId,
      'episode_number': instance.episodeNumber,
      'title': instance.title,
      'description': instance.description,
      'thumbnail_url': instance.thumbnailUrl,
      'duration_minutes': instance.durationMinutes,
      'air_date': instance.airDate?.toIso8601String(),
      'video_assets': instance.videoAssets,
      'watch_progress': instance.watchProgress,
    };

WatchProgressModel _$WatchProgressModelFromJson(Map<String, dynamic> json) =>
    WatchProgressModel(
      progressSeconds: (json['progress_seconds'] as num).toInt(),
      durationSeconds: (json['duration_seconds'] as num).toInt(),
      progressPercentage: (json['progress_percentage'] as num).toDouble(),
      completed: json['completed'] as bool,
      lastWatchedAt: DateTime.parse(json['last_watched_at'] as String),
    );

Map<String, dynamic> _$WatchProgressModelToJson(WatchProgressModel instance) =>
    <String, dynamic>{
      'progress_seconds': instance.progressSeconds,
      'duration_seconds': instance.durationSeconds,
      'progress_percentage': instance.progressPercentage,
      'completed': instance.completed,
      'last_watched_at': instance.lastWatchedAt.toIso8601String(),
    };
