// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContentModel _$ContentModelFromJson(Map<String, dynamic> json) => ContentModel(
      id: (json['id'] as num?)?.toInt(),
      uuid: json['uuid'] as String,
      providerId: (json['provider_id'] as num?)?.toInt(),
      categoryId: (json['category_id'] as num?)?.toInt(),
      type: json['type'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
      posterUrl: json['poster_url'] as String?,
      backdropUrl: json['backdrop_url'] as String?,
      thumbnailUrl: json['thumbnail_url'] as String?,
      trailerUrl: json['trailer_url'] as String?,
      genre: json['genre'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      metadata: _metadataFromJson(json['metadata']),
      maturityRating: json['maturity_rating'] as String?,
      visibility: json['visibility'] as String?,
      viewsCount: (json['views_count'] as num?)?.toInt(),
      publishedAt: json['published_at'] == null
          ? null
          : DateTime.parse(json['published_at'] as String),
      category: json['category'] == null
          ? null
          : CategoryModel.fromJson(json['category'] as Map<String, dynamic>),
      videoAssets: (json['video_assets'] as List<dynamic>?)
          ?.map((e) => VideoAssetModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      isFavorite: json['is_favorite'] as bool?,
      watchProgress: (json['watch_progress'] as num?)?.toDouble(),
      watchHistoryCount: (json['watch_history_count'] as num?)?.toInt(),
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$ContentModelToJson(ContentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'uuid': instance.uuid,
      'provider_id': instance.providerId,
      'category_id': instance.categoryId,
      'type': instance.type,
      'title': instance.title,
      'description': instance.description,
      'duration_seconds': instance.durationSeconds,
      'poster_url': instance.posterUrl,
      'backdrop_url': instance.backdropUrl,
      'thumbnail_url': instance.thumbnailUrl,
      'trailer_url': instance.trailerUrl,
      'genre': instance.genre,
      'tags': instance.tags,
      'metadata': instance.metadata,
      'maturity_rating': instance.maturityRating,
      'visibility': instance.visibility,
      'views_count': instance.viewsCount,
      'published_at': instance.publishedAt?.toIso8601String(),
      'category': instance.category?.toJson(),
      'video_assets': instance.videoAssets?.map((e) => e.toJson()).toList(),
      'is_favorite': instance.isFavorite,
      'watch_progress': instance.watchProgress,
      'watch_history_count': instance.watchHistoryCount,
      'deleted_at': instance.deletedAt?.toIso8601String(),
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
