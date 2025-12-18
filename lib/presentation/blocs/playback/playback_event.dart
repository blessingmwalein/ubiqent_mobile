import 'package:equatable/equatable.dart';

abstract class PlaybackEvent extends Equatable {
  const PlaybackEvent();

  @override
  List<Object?> get props => [];
}

class PlaybackInitializeRequested extends PlaybackEvent {
  final String contentId;
  final String? episodeId;
  final String profileId;

  const PlaybackInitializeRequested({
    required this.contentId,
    this.episodeId,
    required this.profileId,
  });

  @override
  List<Object?> get props => [contentId, episodeId, profileId];
}

class PlaybackResumeRequested extends PlaybackEvent {
  final String contentId;
  final String profileId;

  const PlaybackResumeRequested({
    required this.contentId,
    required this.profileId,
  });

  @override
  List<Object?> get props => [contentId, profileId];
}

class PlaybackProgressUpdateRequested extends PlaybackEvent {
  final String contentId;
  final String profileId;
  final int position;
  final int duration;
  final String? episodeId;

  const PlaybackProgressUpdateRequested({
    required this.contentId,
    required this.profileId,
    required this.position,
    required this.duration,
    this.episodeId,
  });

  @override
  List<Object?> get props => [contentId, profileId, position, duration, episodeId];
}

class PlaybackQualityChanged extends PlaybackEvent {
  final String quality;

  const PlaybackQualityChanged(this.quality);

  @override
  List<Object?> get props => [quality];
}

class PlaybackErrorReported extends PlaybackEvent {
  final String contentId;
  final String errorMessage;
  final String? errorCode;

  const PlaybackErrorReported({
    required this.contentId,
    required this.errorMessage,
    this.errorCode,
  });

  @override
  List<Object?> get props => [contentId, errorMessage, errorCode];
}

class PlaybackDisposed extends PlaybackEvent {
  const PlaybackDisposed();
}
