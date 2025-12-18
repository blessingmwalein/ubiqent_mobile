import 'package:json_annotation/json_annotation.dart';

part 'video_asset_model.g.dart';

@JsonSerializable()
class VideoAssetModel {
  final String uuid;
  @JsonKey(name: 'content_item_id')
  final String contentItemId;
  @JsonKey(name: 'episode_id')
  final String? episodeId;
  final String quality;
  @JsonKey(name: 'file_path')
  final String filePath;
  @JsonKey(name: 'file_size')
  final int? fileSize;
  @JsonKey(name: 'duration_seconds')
  final int? durationSeconds;
  @JsonKey(name: 'hls_manifest_path')
  final String? hlsManifestPath;
  final String status;

  VideoAssetModel({
    required this.uuid,
    required this.contentItemId,
    this.episodeId,
    required this.quality,
    required this.filePath,
    this.fileSize,
    this.durationSeconds,
    this.hlsManifestPath,
    required this.status,
  });

  factory VideoAssetModel.fromJson(Map<String, dynamic> json) => _$VideoAssetModelFromJson(json);
  Map<String, dynamic> toJson() => _$VideoAssetModelToJson(this);
}
