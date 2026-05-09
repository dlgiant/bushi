import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

/// One named camera angle for a technique, backed by a bundled video asset.
class VideoAngle {
  const VideoAngle({required this.name, required this.assetPath});

  final String name;
  final String assetPath;
}

/// Synchronized multi-angle player for a single martial-arts technique.
///
/// Initializes one [VideoPlayerController] per angle up front so switching
/// angles is instant and preserves the playback position — the user stays
/// at the same moment of the technique regardless of which camera they're
/// watching.
class MultiAngleVideoPlayer extends StatefulWidget {
  const MultiAngleVideoPlayer({
    super.key,
    required this.angles,
    this.initialAngleIndex = 0,
  }) : assert(angles.length > 0, 'Need at least one angle');

  final List<VideoAngle> angles;
  final int initialAngleIndex;

  @override
  State<MultiAngleVideoPlayer> createState() => _MultiAngleVideoPlayerState();
}

class _MultiAngleVideoPlayerState extends State<MultiAngleVideoPlayer> {
  static const _speeds = <double>[0.25, 0.5, 1.0];

  late final List<VideoPlayerController> _controllers;
  late int _activeIndex;
  double _playbackSpeed = 1.0;
  bool _initialized = false;

  VideoPlayerController get _active => _controllers[_activeIndex];

  @override
  void initState() {
    super.initState();
    _activeIndex = widget.initialAngleIndex;
    _controllers = widget.angles
        .map((a) => VideoPlayerController.asset(a.assetPath))
        .toList(growable: false);
    _initAll();
  }

  Future<void> _initAll() async {
    await Future.wait(_controllers.map((c) => c.initialize()));
    if (!mounted) return;
    setState(() => _initialized = true);
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _switchAngle(int newIndex) async {
    if (newIndex == _activeIndex) return;
    final old = _active;
    final wasPlaying = old.value.isPlaying;
    final position = old.value.position;
    await old.pause();
    final target = _controllers[newIndex];
    await target.seekTo(position);
    await target.setPlaybackSpeed(_playbackSpeed);
    if (wasPlaying) {
      await target.play();
    }
    if (!mounted) return;
    setState(() => _activeIndex = newIndex);
  }

  Future<void> _togglePlayPause() async {
    if (_active.value.isPlaying) {
      await _active.pause();
    } else {
      await _active.play();
    }
  }

  Future<void> _setSpeed(double speed) async {
    await _active.setPlaybackSpeed(speed);
    if (!mounted) return;
    setState(() => _playbackSpeed = speed);
  }

  @override
  Widget build(BuildContext context) {
    if (!_initialized) {
      return const AspectRatio(
        aspectRatio: 16 / 9,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return ListenableBuilder(
      listenable: _active,
      builder: (context, _) {
        final value = _active.value;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AspectRatio(
              aspectRatio: value.aspectRatio,
              child: VideoPlayer(_active),
            ),
            VideoProgressIndicator(_active, allowScrubbing: true),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(
                      value.isPlaying ? Icons.pause : Icons.play_arrow,
                    ),
                    onPressed: _togglePlayPause,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Wrap(
                      spacing: 4,
                      children: [
                        for (final s in _speeds)
                          ChoiceChip(
                            label: Text('${s}x'),
                            selected: _playbackSpeed == s,
                            onSelected: (sel) {
                              if (sel) _setSpeed(s);
                            },
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            SegmentedButton<int>(
              segments: [
                for (var i = 0; i < widget.angles.length; i++)
                  ButtonSegment(
                    value: i,
                    label: Text(widget.angles[i].name),
                  ),
              ],
              selected: {_activeIndex},
              onSelectionChanged: (s) => _switchAngle(s.first),
            ),
          ],
        );
      },
    );
  }
}
