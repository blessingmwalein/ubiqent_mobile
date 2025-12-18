import 'package:json_annotation/json_annotation.dart';

part 'playback_token_model.g.dart';

@JsonSerializable()
class PlaybackTokenModel {
  final String token;
  @JsonKey(name: 'expires_at')
  final String expiresAt;

  PlaybackTokenModel({
    required this.token,
    required this.expiresAt,
  });

  factory PlaybackTokenModel.fromJson(Map<String, dynamic> json) {
    // Handle wrapped response: {"data": {"token": "...", "expires_at": "..."}}
    final data = json['data'] ?? json;
    return PlaybackTokenModel(
      token: data['token'] as String,
      expiresAt: data['expires_at'] as String,
    );
  }

  Map<String, dynamic> toJson() => _$PlaybackTokenModelToJson(this);
}

@JsonSerializable()
class PlaybackVariant {
  final String quality;
  final int bandwidth;
  final String resolution;
  final String url;

  PlaybackVariant({
    required this.quality,
    required this.bandwidth,
    required this.resolution,
    required this.url,
  });

  factory PlaybackVariant.fromJson(Map<String, dynamic> json) => _$PlaybackVariantFromJson(json);
  Map<String, dynamic> toJson() => _$PlaybackVariantToJson(this);
}

@JsonSerializable()
class PlaybackHlsResponse {
  @JsonKey(name: 'content_id')
  final int contentId;
  final String title;
  final List<PlaybackVariant> variants;
  @JsonKey(name: 'resume_position')
  final int resumePosition;
  final int duration;
  final String token;
  @JsonKey(name: 'expires_at')
  final String expiresAt;

  PlaybackHlsResponse({
    required this.contentId,
    required this.title,
    required this.variants,
    required this.resumePosition,
    required this.duration,
    required this.token,
    required this.expiresAt,
  });

  factory PlaybackHlsResponse.fromJson(Map<String, dynamic> json) {
    // Handle wrapped response: {"data": {...}}
    final data = json['data'] ?? json;
    return PlaybackHlsResponse(
      contentId: data['content_id'] as int,
      title: data['title'] as String,
      variants: (data['variants'] as List)
          .map((v) => PlaybackVariant.fromJson(v as Map<String, dynamic>))
          .toList(),
      resumePosition: data['resume_position'] as int,
      duration: data['duration'] as int,
      token: data['token'] as String,
      expiresAt: data['expires_at'] as String,
    );
  }

  Map<String, dynamic> toJson() => _$PlaybackHlsResponseToJson(this);
}

@JsonSerializable()
class PlaybackResumeResponse {
  final int position;

  PlaybackResumeResponse({required this.position});

  factory PlaybackResumeResponse.fromJson(Map<String, dynamic> json) {
    // Handle wrapped response: {"data": {"position": 0}}
    final data = json['data'] ?? json;
    return PlaybackResumeResponse(
      position: data['position'] as int,
    );
  }

  Map<String, dynamic> toJson() => _$PlaybackResumeResponseToJson(this);
}

@JsonSerializable()
class PlaybackTokenRequest {
  @JsonKey(name: 'content_item_id')
  final int contentItemId;
  @JsonKey(name: 'profile_id')
  final int profileId;

  PlaybackTokenRequest({
    required this.contentItemId,
    required this.profileId,
  });

  Map<String, dynamic> toJson() => {
    'content_item_id': contentItemId,
    'profile_id': profileId,
  };
}
