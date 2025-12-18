// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'watch_history_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WatchHistoryModel _$WatchHistoryModelFromJson(Map<String, dynamic> json) =>
    WatchHistoryModel(
      id: (json['id'] as num).toInt(),
      profileId: json['profile_id'] as String,
      contentItemId: json['content_item_id'] as String?,
      episodeId: json['episode_id'] as String?,
      progressSeconds: (json['progress_seconds'] as num).toInt(),
      durationSeconds: (json['duration_seconds'] as num).toInt(),
      progressPercentage: (json['progress_percentage'] as num).toDouble(),
      completed: json['completed'] as bool,
      lastWatchedAt: DateTime.parse(json['last_watched_at'] as String),
      contentItem: json['content_item'] == null
          ? null
          : ContentModel.fromJson(json['content_item'] as Map<String, dynamic>),
      episode: json['episode'] == null
          ? null
          : EpisodeModel.fromJson(json['episode'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WatchHistoryModelToJson(WatchHistoryModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'profile_id': instance.profileId,
      'content_item_id': instance.contentItemId,
      'episode_id': instance.episodeId,
      'progress_seconds': instance.progressSeconds,
      'duration_seconds': instance.durationSeconds,
      'progress_percentage': instance.progressPercentage,
      'completed': instance.completed,
      'last_watched_at': instance.lastWatchedAt.toIso8601String(),
      'content_item': instance.contentItem,
      'episode': instance.episode,
    };
