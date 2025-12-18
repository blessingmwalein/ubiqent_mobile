import 'package:json_annotation/json_annotation.dart';
import 'category_model.dart';
import 'video_asset_model.dart';

part 'content_model.g.dart';

// Custom converter for metadata field that can be either array or map
Map<String, dynamic>? _metadataFromJson(dynamic json) {
  if (json == null) return null;
  if (json is Map) return json as Map<String, dynamic>;
  if (json is List && json.isEmpty) return null; // Empty array becomes null
  return null; // Any other case becomes null
}

@JsonSerializable(explicitToJson: true)
class ContentModel {
  final int? id;
  final String uuid;
  @JsonKey(name: 'provider_id')
  final int? providerId;
  @JsonKey(name: 'category_id')
  final int? categoryId;
  final String type;
  final String title;
  final String? description;
  @JsonKey(name: 'duration_seconds')
  final int? durationSeconds;
  @JsonKey(name: 'poster_url')
  final String? posterUrl;
  @JsonKey(name: 'backdrop_url')
  final String? backdropUrl;
  @JsonKey(name: 'thumbnail_url')
  final String? thumbnailUrl;
  @JsonKey(name: 'trailer_url')
  final String? trailerUrl;
  final String? genre;
  final List<String>? tags;
  @JsonKey(fromJson: _metadataFromJson)
  final Map<String, dynamic>? metadata;
  @JsonKey(name: 'maturity_rating')
  final String? maturityRating;
  final String? visibility;
  @JsonKey(name: 'views_count')
  final int? viewsCount;
  @JsonKey(name: 'published_at')
  final DateTime? publishedAt;
  final CategoryModel? category;
  @JsonKey(name: 'video_assets')
  final List<VideoAssetModel>? videoAssets;
  @JsonKey(name: 'is_favorite')
  final bool? isFavorite;
  @JsonKey(name: 'watch_progress')
  final double? watchProgress;
  @JsonKey(name: 'watch_history_count')
  final int? watchHistoryCount;
  @JsonKey(name: 'deleted_at')
  final DateTime? deletedAt;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;
  @JsonKey(name: 'updated_at')
  final DateTime? updatedAt;

  ContentModel({
    this.id,
    required this.uuid,
    this.providerId,
    this.categoryId,
    required this.type,
    required this.title,
    this.description,
    this.durationSeconds,
    this.posterUrl,
    this.backdropUrl,
    this.thumbnailUrl,
    this.trailerUrl,
    this.genre,
    this.tags,
    this.metadata,
    this.maturityRating,
    this.visibility,
    this.viewsCount,
    this.publishedAt,
    this.category,
    this.videoAssets,
    this.isFavorite,
    this.watchProgress,
    this.watchHistoryCount,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  factory ContentModel.fromJson(Map<String, dynamic> json) => _$ContentModelFromJson(json);
  Map<String, dynamic> toJson() => _$ContentModelToJson(this);

  bool get isMovie => type == 'movie';
  bool get isShow => type == 'show';
  bool get isPublished => (visibility ?? 'public') == 'public' && publishedAt != null;
}
