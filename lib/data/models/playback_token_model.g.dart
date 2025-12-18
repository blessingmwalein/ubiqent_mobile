// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playback_token_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlaybackTokenModel _$PlaybackTokenModelFromJson(Map<String, dynamic> json) =>
    PlaybackTokenModel(
      token: json['token'] as String,
      expiresAt: json['expires_at'] as String,
    );

Map<String, dynamic> _$PlaybackTokenModelToJson(PlaybackTokenModel instance) =>
    <String, dynamic>{
      'token': instance.token,
      'expires_at': instance.expiresAt,
    };

PlaybackVariant _$PlaybackVariantFromJson(Map<String, dynamic> json) =>
    PlaybackVariant(
      quality: json['quality'] as String,
      bandwidth: (json['bandwidth'] as num).toInt(),
      resolution: json['resolution'] as String,
      url: json['url'] as String,
    );

Map<String, dynamic> _$PlaybackVariantToJson(PlaybackVariant instance) =>
    <String, dynamic>{
      'quality': instance.quality,
      'bandwidth': instance.bandwidth,
      'resolution': instance.resolution,
      'url': instance.url,
    };

PlaybackHlsResponse _$PlaybackHlsResponseFromJson(Map<String, dynamic> json) =>
    PlaybackHlsResponse(
      contentId: (json['content_id'] as num).toInt(),
      title: json['title'] as String,
      variants: (json['variants'] as List<dynamic>)
          .map((e) => PlaybackVariant.fromJson(e as Map<String, dynamic>))
          .toList(),
      resumePosition: (json['resume_position'] as num).toInt(),
      duration: (json['duration'] as num).toInt(),
      token: json['token'] as String,
      expiresAt: json['expires_at'] as String,
    );

Map<String, dynamic> _$PlaybackHlsResponseToJson(
        PlaybackHlsResponse instance) =>
    <String, dynamic>{
      'content_id': instance.contentId,
      'title': instance.title,
      'variants': instance.variants,
      'resume_position': instance.resumePosition,
      'duration': instance.duration,
      'token': instance.token,
      'expires_at': instance.expiresAt,
    };

PlaybackResumeResponse _$PlaybackResumeResponseFromJson(
        Map<String, dynamic> json) =>
    PlaybackResumeResponse(
      position: (json['position'] as num).toInt(),
    );

Map<String, dynamic> _$PlaybackResumeResponseToJson(
        PlaybackResumeResponse instance) =>
    <String, dynamic>{
      'position': instance.position,
    };

PlaybackTokenRequest _$PlaybackTokenRequestFromJson(
        Map<String, dynamic> json) =>
    PlaybackTokenRequest(
      contentItemId: (json['content_item_id'] as num).toInt(),
      profileId: (json['profile_id'] as num).toInt(),
    );

Map<String, dynamic> _$PlaybackTokenRequestToJson(
        PlaybackTokenRequest instance) =>
    <String, dynamic>{
      'content_item_id': instance.contentItemId,
      'profile_id': instance.profileId,
    };
