import 'package:equatable/equatable.dart';
import '../../../data/models/playback_token_model.dart';

abstract class PlaybackState extends Equatable {
  const PlaybackState();

  @override
  List<Object?> get props => [];
}

class PlaybackInitial extends PlaybackState {
  const PlaybackInitial();
}

class PlaybackLoading extends PlaybackState {
  const PlaybackLoading();
}

class PlaybackReady extends PlaybackState {
  final PlaybackTokenModel token;
  final String streamUrl;
  final int? resumePosition;
  final List<String> qualityOptions;
  final String currentQuality;
  final PlaybackHlsResponse? hlsData;

  const PlaybackReady({
    required this.token,
    required this.streamUrl,
    this.resumePosition,
    this.qualityOptions = const [],
    this.currentQuality = 'auto',
    this.hlsData,
  });

  @override
  List<Object?> get props => [
        token,
        streamUrl,
        resumePosition,
        qualityOptions,
        currentQuality,
        hlsData,
      ];

  PlaybackReady copyWith({
    PlaybackTokenModel? token,
    String? streamUrl,
    int? resumePosition,
    List<String>? qualityOptions,
    String? currentQuality,
    PlaybackHlsResponse? hlsData,
  }) {
    return PlaybackReady(
      token: token ?? this.token,
      streamUrl: streamUrl ?? this.streamUrl,
      resumePosition: resumePosition ?? this.resumePosition,
      qualityOptions: qualityOptions ?? this.qualityOptions,
      currentQuality: currentQuality ?? this.currentQuality,
      hlsData: hlsData ?? this.hlsData,
    );
  }
}

class PlaybackError extends PlaybackState {
  final String message;

  const PlaybackError(this.message);

  @override
  List<Object?> get props => [message];
}

class PlaybackProgressUpdating extends PlaybackState {
  const PlaybackProgressUpdating();
}

class PlaybackProgressUpdateSuccess extends PlaybackState {
  const PlaybackProgressUpdateSuccess();
}
