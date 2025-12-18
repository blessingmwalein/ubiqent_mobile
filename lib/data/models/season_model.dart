import 'package:json_annotation/json_annotation.dart';
import 'episode_model.dart';

part 'season_model.g.dart';

@JsonSerializable()
class SeasonModel {
  final String uuid;
  @JsonKey(name: 'show_id')
  final String showId;
  @JsonKey(name: 'season_number')
  final int seasonNumber;
  @JsonKey(name: 'episode_count')
  final int episodeCount;
  final List<EpisodeModel>? episodes;

  SeasonModel({
    required this.uuid,
    required this.showId,
    required this.seasonNumber,
    required this.episodeCount,
    this.episodes,
  });

  factory SeasonModel.fromJson(Map<String, dynamic> json) => _$SeasonModelFromJson(json);
  Map<String, dynamic> toJson() => _$SeasonModelToJson(this);
}
