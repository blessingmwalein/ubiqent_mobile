import 'package:json_annotation/json_annotation.dart';
import 'season_model.dart';

part 'show_model.g.dart';

@JsonSerializable()
class ShowModel {
  final String uuid;
  @JsonKey(name: 'content_item_id')
  final String contentItemId;
  @JsonKey(name: 'total_seasons')
  final int totalSeasons;
  @JsonKey(name: 'total_episodes')
  final int totalEpisodes;
  final String status;
  final List<SeasonModel>? seasons;

  ShowModel({
    required this.uuid,
    required this.contentItemId,
    required this.totalSeasons,
    required this.totalEpisodes,
    required this.status,
    this.seasons,
  });

  factory ShowModel.fromJson(Map<String, dynamic> json) => _$ShowModelFromJson(json);
  Map<String, dynamic> toJson() => _$ShowModelToJson(this);
}
