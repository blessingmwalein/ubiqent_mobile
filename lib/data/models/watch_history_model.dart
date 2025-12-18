import 'package:json_annotation/json_annotation.dart';
import 'content_model.dart';
import 'episode_model.dart';

part 'watch_history_model.g.dart';

@JsonSerializable()
class WatchHistoryModel {
  final int id;
  @JsonKey(name: 'profile_id')
  final String profileId;
  @JsonKey(name: 'content_item_id')
  final String? contentItemId;
  @JsonKey(name: 'episode_id')
  final String? episodeId;
  @JsonKey(name: 'progress_seconds')
  final int progressSeconds;
  @JsonKey(name: 'duration_seconds')
  final int durationSeconds;
  @JsonKey(name: 'progress_percentage')
  final double progressPercentage;
  final bool completed;
  @JsonKey(name: 'last_watched_at')
  final DateTime lastWatchedAt;
  @JsonKey(name: 'content_item')
  final ContentModel? contentItem;
  final EpisodeModel? episode;

  WatchHistoryModel({
    required this.id,
    required this.profileId,
    this.contentItemId,
    this.episodeId,
    required this.progressSeconds,
    required this.durationSeconds,
    required this.progressPercentage,
    required this.completed,
    required this.lastWatchedAt,
    this.contentItem,
    this.episode,
  });

  factory WatchHistoryModel.fromJson(Map<String, dynamic> json) => _$WatchHistoryModelFromJson(json);
  Map<String, dynamic> toJson() => _$WatchHistoryModelToJson(this);
}
