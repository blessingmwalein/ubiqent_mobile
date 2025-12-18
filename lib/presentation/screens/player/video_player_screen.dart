import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player/video_player.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../data/models/content_model.dart';
import '../../blocs/playback/playback_bloc.dart';
import '../../blocs/playback/playback_event.dart';
import '../../blocs/playback/playback_state.dart';

class VideoPlayerScreen extends StatefulWidget {
  final ContentModel content;
  final String? episodeId;
  final String profileId;

  const VideoPlayerScreen({
    super.key,
    required this.content,
    this.episodeId,
    required this.profileId,
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  VideoPlayerController? _controller;
  bool _isPlaying = false;
  bool _showControls = true;
  bool _isBuffering = false;
  Timer? _hideControlsTimer;
  Timer? _progressTimer;
  double _currentPosition = 0;
  double _duration = 0;
  bool _isSeeking = false;

  @override
  void initState() {
    super.initState();
    // Set landscape orientation
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    // Hide system UI
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    // Initialize playback - use integer ID instead of UUID
    final contentId = widget.content.id?.toString() ?? widget.content.uuid;
    context.read<PlaybackBloc>().add(
          PlaybackInitializeRequested(
            contentId: contentId,
            episodeId: widget.episodeId,
            profileId: widget.profileId,
          ),
        );
  }

  @override
  void dispose() {
    _hideControlsTimer?.cancel();
    _progressTimer?.cancel();
    _controller?.dispose();
    // Restore orientation
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    // Restore system UI
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    context.read<PlaybackBloc>().add(const PlaybackDisposed());
    super.dispose();
  }

  void _initializeVideoPlayer(String url, int? resumePosition) async {
    _controller = VideoPlayerController.networkUrl(Uri.parse(url));

    _controller!.addListener(() {
      if (mounted) {
        setState(() {
          _isPlaying = _controller!.value.isPlaying;
          _isBuffering = _controller!.value.isBuffering;
          if (!_isSeeking) {
            _currentPosition = _controller!.value.position.inSeconds.toDouble();
          }
          _duration = _controller!.value.duration.inSeconds.toDouble();
        });
      }
    });

    try {
      await _controller!.initialize();
      if (resumePosition != null && resumePosition > 0) {
        await _controller!.seekTo(Duration(seconds: resumePosition));
      }
      await _controller!.play();
      _startProgressTracking();
      _startHideControlsTimer();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to load video: $e')),
        );
      }
    }
  }

  void _startProgressTracking() {
    _progressTimer?.cancel();
    _progressTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
      if (_controller != null && _controller!.value.isPlaying) {
        final position = _controller!.value.position.inSeconds;
        final duration = _controller!.value.duration.inSeconds;
        if (position > 0 && duration > 0) {
          context.read<PlaybackBloc>().add(
                PlaybackProgressUpdateRequested(
                  contentId: widget.content.uuid,
                  profileId: widget.profileId,
                  position: position,
                  duration: duration,
                  episodeId: widget.episodeId,
                ),
              );
        }
      }
    });
  }

  void _togglePlayPause() {
    if (_controller == null) return;
    setState(() {
      if (_controller!.value.isPlaying) {
        _controller!.pause();
      } else {
        _controller!.play();
        _startHideControlsTimer();
      }
    });
  }

  void _seekTo(double seconds) {
    if (_controller == null) return;
    _controller!.seekTo(Duration(seconds: seconds.toInt()));
  }

  void _skipForward() {
    if (_controller == null) return;
    final newPosition = _controller!.value.position + const Duration(seconds: 10);
    _controller!.seekTo(newPosition);
  }

  void _skipBackward() {
    if (_controller == null) return;
    final newPosition = _controller!.value.position - const Duration(seconds: 10);
    _controller!.seekTo(newPosition);
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });
    if (_showControls && _isPlaying) {
      _startHideControlsTimer();
    }
  }

  void _startHideControlsTimer() {
    _hideControlsTimer?.cancel();
    _hideControlsTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && _isPlaying) {
        setState(() {
          _showControls = false;
        });
      }
    });
  }

  String _formatDuration(double seconds) {
    final duration = Duration(seconds: seconds.toInt());
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final secs = duration.inSeconds.remainder(60);

    if (hours > 0) {
      return '${hours.toString().padLeft(1, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(1, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocListener<PlaybackBloc, PlaybackState>(
        listener: (context, state) {
          if (state is PlaybackReady) {
            _initializeVideoPlayer(state.streamUrl, state.resumePosition);
          } else if (state is PlaybackError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
            Navigator.of(context).pop();
          }
        },
        child: BlocBuilder<PlaybackBloc, PlaybackState>(
          builder: (context, state) {
            if (state is PlaybackLoading) {
              return _buildLoadingState();
            }

            if (state is PlaybackError) {
              return _buildErrorState(state.message);
            }

            if (state is PlaybackReady && _controller != null) {
              return _buildPlayer();
            }

            return _buildLoadingState();
          },
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.brandBlue),
          ),
          const SizedBox(height: 16),
          Text(
            'Loading video...',
            style: AppTextStyles.body(color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.error_outline,
            color: Colors.red,
            size: 64,
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: AppTextStyles.body(color: Colors.white),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.brandBlue,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            ),
            child: const Text('Go Back'),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayer() {
    return GestureDetector(
      onTap: _toggleControls,
      child: Stack(
        children: [
          // Video player
          Center(
            child: AspectRatio(
              aspectRatio: _controller!.value.aspectRatio,
              child: VideoPlayer(_controller!),
            ),
          ),

          // Buffering indicator
          if (_isBuffering)
            const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.brandBlue),
              ),
            ),

          // Controls overlay
          if (_showControls) _buildControls(),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withOpacity(0.7),
            Colors.transparent,
            Colors.transparent,
            Colors.black.withOpacity(0.7),
          ],
          stops: const [0.0, 0.3, 0.7, 1.0],
        ),
      ),
      child: Column(
        children: [
          // Top bar
          _buildTopBar(),

          const Spacer(),

          // Center controls
          _buildCenterControls(),

          const Spacer(),

          // Bottom bar
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Back button
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
              onPressed: () => Navigator.of(context).pop(),
            ),
            const SizedBox(width: 16),
            // Title
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.content.title,
                    style: AppTextStyles.contentRowTitle(color: Colors.white),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (widget.episodeId != null)
                    Text(
                      'Episode',
                      style: AppTextStyles.small(color: Colors.white70),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCenterControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Skip backward
        IconButton(
          icon: const Icon(Icons.replay_10, color: Colors.white, size: 48),
          onPressed: _skipBackward,
        ),
        const SizedBox(width: 32),
        // Play/Pause
        IconButton(
          icon: Icon(
            _isPlaying ? Icons.pause : Icons.play_arrow,
            color: Colors.white,
            size: 64,
          ),
          onPressed: _togglePlayPause,
        ),
        const SizedBox(width: 32),
        // Skip forward
        IconButton(
          icon: const Icon(Icons.forward_10, color: Colors.white, size: 48),
          onPressed: _skipForward,
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Progress bar
            Row(
              children: [
                Text(
                  _formatDuration(_currentPosition),
                  style: AppTextStyles.small(color: Colors.white),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SliderTheme(
                    data: SliderThemeData(
                      trackHeight: 4,
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 6,
                      ),
                      overlayShape: const RoundSliderOverlayShape(
                        overlayRadius: 12,
                      ),
                    ),
                    child: Slider(
                      value: _currentPosition.clamp(0, _duration),
                      max: _duration > 0 ? _duration : 1,
                      activeColor: AppColors.brandBlue,
                      inactiveColor: Colors.white30,
                      onChanged: (value) {
                        setState(() {
                          _isSeeking = true;
                          _currentPosition = value;
                        });
                      },
                      onChangeEnd: (value) {
                        _seekTo(value);
                        setState(() {
                          _isSeeking = false;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _formatDuration(_duration),
                  style: AppTextStyles.small(color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Additional controls
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    // Quality selector (placeholder)
                    TextButton.icon(
                      onPressed: () {
                        // TODO: Show quality selector
                      },
                      icon: const Icon(Icons.hd, color: Colors.white),
                      label: Text(
                        'Auto',
                        style: AppTextStyles.small(color: Colors.white),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    // Subtitles (placeholder)
                    IconButton(
                      icon: const Icon(Icons.closed_caption, color: Colors.white),
                      onPressed: () {
                        // TODO: Show subtitle selector
                      },
                    ),
                    // Settings (placeholder)
                    IconButton(
                      icon: const Icon(Icons.settings, color: Colors.white),
                      onPressed: () {
                        // TODO: Show settings menu
                      },
                    ),
                    // Fullscreen toggle
                    IconButton(
                      icon: const Icon(Icons.fullscreen, color: Colors.white),
                      onPressed: () {
                        // Already in fullscreen
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
