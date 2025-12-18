import 'package:json_annotation/json_annotation.dart';
import 'video_asset_model.dart';

part 'episode_model.g.dart';

@JsonSerializable()
class EpisodeModel {
  final String uuid;
  @JsonKey(name: 'season_id')
  final String seasonId;
  @JsonKey(name: 'episode_number')
  final int episodeNumber;
  final String title;
  final String? description;
  @JsonKey(name: 'thumbnail_url')
  final String? thumbnailUrl;
  @JsonKey(name: 'duration_minutes')
  final int? durationMinutes;
  @JsonKey(name: 'air_date')
  final DateTime? airDate;
  @JsonKey(name: 'video_assets')
  final List<VideoAssetModel>? videoAssets;
  @JsonKey(name: 'watch_progress')
  final WatchProgressModel? watchProgress;

  EpisodeModel({
    required this.uuid,
    required this.seasonId,
    required this.episodeNumber,
    required this.title,
    this.description,
    this.thumbnailUrl,
    this.durationMinutes,
    this.airDate,
    this.videoAssets,
    this.watchProgress,
  });

  factory EpisodeModel.fromJson(Map<String, dynamic> json) => _$EpisodeModelFromJson(json);
  Map<String, dynamic> toJson() => _$EpisodeModelToJson(this);
}

@JsonSerializable()
class WatchProgressModel {
  @JsonKey(name: 'progress_seconds')
  final int progressSeconds;
  @JsonKey(name: 'duration_seconds')
  final int durationSeconds;
  @JsonKey(name: 'progress_percentage')
  final double progressPercentage;
  final bool completed;
  @JsonKey(name: 'last_watched_at')
  final DateTime lastWatchedAt;

  WatchProgressModel({
    required this.progressSeconds,
    required this.durationSeconds,
    required this.progressPercentage,
    required this.completed,
    required this.lastWatchedAt,
  });

  factory WatchProgressModel.fromJson(Map<String, dynamic> json) => _$WatchProgressModelFromJson(json);
  Map<String, dynamic> toJson() => _$WatchProgressModelToJson(this);
}
