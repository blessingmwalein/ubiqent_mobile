// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_asset_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VideoAssetModel _$VideoAssetModelFromJson(Map<String, dynamic> json) =>
    VideoAssetModel(
      uuid: json['uuid'] as String,
      contentItemId: json['content_item_id'] as String,
      episodeId: json['episode_id'] as String?,
      quality: json['quality'] as String,
      filePath: json['file_path'] as String,
      fileSize: (json['file_size'] as num?)?.toInt(),
      durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
      hlsManifestPath: json['hls_manifest_path'] as String?,
      status: json['status'] as String,
    );

Map<String, dynamic> _$VideoAssetModelToJson(VideoAssetModel instance) =>
    <String, dynamic>{
      'uuid': instance.uuid,
      'content_item_id': instance.contentItemId,
      'episode_id': instance.episodeId,
      'quality': instance.quality,
      'file_path': instance.filePath,
      'file_size': instance.fileSize,
      'duration_seconds': instance.durationSeconds,
      'hls_manifest_path': instance.hlsManifestPath,
      'status': instance.status,
    };
