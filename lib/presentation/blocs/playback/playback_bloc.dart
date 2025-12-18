import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/playback_token_model.dart';
import '../../../data/repositories/playback_repository_impl.dart';
import 'playback_event.dart';
import 'playback_state.dart';

class PlaybackBloc extends Bloc<PlaybackEvent, PlaybackState> {
  final PlaybackRepository playbackRepository;
  Timer? _progressTimer;

  PlaybackBloc({required this.playbackRepository}) : super(const PlaybackInitial()) {
    on<PlaybackInitializeRequested>(_onInitializeRequested);
    on<PlaybackResumeRequested>(_onResumeRequested);
    on<PlaybackProgressUpdateRequested>(_onProgressUpdated);
    on<PlaybackQualityChanged>(_onQualityChanged);
    on<PlaybackErrorReported>(_onErrorReported);
    on<PlaybackDisposed>(_onDisposed);
  }

  Future<void> _onInitializeRequested(
    PlaybackInitializeRequested event,
    Emitter<PlaybackState> emit,
  ) async {
    emit(const PlaybackLoading());

    try {
      // Parse IDs - they should be integers
      final contentItemId = int.tryParse(event.contentId);
      final profileId = int.tryParse(event.profileId);

      if (contentItemId == null || profileId == null) {
        emit(PlaybackError('Invalid content ID or profile ID'));
        return;
      }

      // Step 1: Request playback token
      final tokenRequest = PlaybackTokenRequest(
        contentItemId: contentItemId,
        profileId: profileId,
      );

      final tokenResult = await playbackRepository.requestPlaybackToken(tokenRequest);

      await tokenResult.fold(
        (failure) async {
          emit(PlaybackError(failure.message));
        },
        (tokenModel) async {
          // Step 2: Get HLS data using the token
          final hlsResult = await playbackRepository.getHlsData(tokenModel.token);

          await hlsResult.fold(
            (failure) async {
              emit(PlaybackError(failure.message));
            },
            (hlsData) async {
              // Get the video URL from variants (prefer original quality)
              if (hlsData.variants.isEmpty) {
                emit(const PlaybackError('No video variants available'));
                return;
              }

              final streamUrl = hlsData.variants.first.url;
              final qualities = hlsData.variants.map((v) => v.quality).toList();

              // Step 3: Get resume position (use content_id from HLS response)
              final resumeResult = await playbackRepository.getResumePosition(
                hlsData.contentId.toString(),
                profileId.toString(),
              );
              final resumePosition = resumeResult.fold(
                (failure) => hlsData.resumePosition,
                (data) => data['position'] as int? ?? hlsData.resumePosition,
              );

              emit(PlaybackReady(
                token: tokenModel,
                streamUrl: streamUrl,
                resumePosition: resumePosition,
                qualityOptions: qualities,
                currentQuality: qualities.first,
                hlsData: hlsData,
              ));
            },
          );
        },
      );
    } catch (e) {
      emit(PlaybackError('Failed to initialize playback: ${e.toString()}'));
    }
  }

  Future<void> _onResumeRequested(
    PlaybackResumeRequested event,
    Emitter<PlaybackState> emit,
  ) async {
    final result = await playbackRepository.getResumePosition(
      event.contentId,
      event.profileId,
    );

    result.fold(
      (failure) {
        // Ignore failure, just start from beginning
      },
      (data) {
        if (state is PlaybackReady) {
          final currentState = state as PlaybackReady;
          emit(currentState.copyWith(
            resumePosition: data['position'] as int?,
          ));
        }
      },
    );
  }

  Future<void> _onProgressUpdated(
    PlaybackProgressUpdateRequested event,
    Emitter<PlaybackState> emit,
  ) async {
    // Update progress in background
    final data = {
      'content_id': event.contentId,
      'profile_id': event.profileId,
      'position': event.position,
      'duration': event.duration,
      if (event.episodeId != null) 'episode_id': event.episodeId,
    };

    await playbackRepository.updateProgress(data);
  }

  Future<void> _onQualityChanged(
    PlaybackQualityChanged event,
    Emitter<PlaybackState> emit,
  ) async {
    if (state is PlaybackReady) {
      final currentState = state as PlaybackReady;
      emit(currentState.copyWith(currentQuality: event.quality));
    }
  }

  Future<void> _onErrorReported(
    PlaybackErrorReported event,
    Emitter<PlaybackState> emit,
  ) async {
    final data = {
      'content_id': event.contentId,
      'error_message': event.errorMessage,
      if (event.errorCode != null) 'error_code': event.errorCode,
    };

    await playbackRepository.reportError(data);
  }

  Future<void> _onDisposed(
    PlaybackDisposed event,
    Emitter<PlaybackState> emit,
  ) async {
    _progressTimer?.cancel();
    _progressTimer = null;
  }

  @override
  Future<void> close() {
    _progressTimer?.cancel();
    return super.close();
  }
}
