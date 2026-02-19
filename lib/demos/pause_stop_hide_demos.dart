import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

// Scenario 1 — bad: audio player that auto-plays with no controls
class _BadAudioPlayer extends StatelessWidget {
  const _BadAudioPlayer();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Icon(Icons.music_note, color: Colors.white),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ambient Background',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Auto-playing',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
              // No play/pause control
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(20, (i) {
              const heights = [
                8.0, 16.0, 24.0, 12.0, 20.0, 28.0, 16.0, 8.0, 24.0, 20.0,
                12.0, 28.0, 16.0, 8.0, 24.0, 20.0, 12.0, 16.0, 24.0, 8.0,
              ];
              return Container(
                width: 4,
                height: heights[i],
                color: Colors.blue,
              );
            }),
          ),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('0:08', style: TextStyle(color: Colors.grey, fontSize: 12)),
              Text('2:30', style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}

// Scenario 1 — good: audio player that starts paused, user initiates playback
class _GoodAudioPlayer extends StatefulWidget {
  const _GoodAudioPlayer();

  @override
  State<_GoodAudioPlayer> createState() => _GoodAudioPlayerState();
}

class _GoodAudioPlayerState extends State<_GoodAudioPlayer> {
  bool _isPlaying = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Icon(Icons.music_note, color: Colors.white),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ambient Background',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Tap play to start',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
              Semantics(
                label: _isPlaying ? 'Pause audio' : 'Play audio',
                child: IconButton(
                  onPressed: () =>
                      setState(() => _isPlaying = !_isPlaying),
                  icon: Icon(
                    _isPlaying
                        ? Icons.pause_circle_filled
                        : Icons.play_circle_filled,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(20, (i) {
              const heights = [
                8.0, 16.0, 24.0, 12.0, 20.0, 28.0, 16.0, 8.0, 24.0, 20.0,
                12.0, 28.0, 16.0, 8.0, 24.0, 20.0, 12.0, 16.0, 24.0, 8.0,
              ];
              return Container(
                width: 4,
                height: heights[i],
                color: _isPlaying ? Colors.blue : Colors.grey.shade700,
              );
            }),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _isPlaying ? '0:08' : '0:00',
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const Text(
                '2:30',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Scenario 2 — bad: video player that auto-plays with no controls
class _BadVideoPlayer extends StatelessWidget {
  const _BadVideoPlayer();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 160,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(
            child: Icon(Icons.videocam, color: Colors.white30, size: 48),
          ),
        ),
        Positioned(
          top: 8,
          left: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            color: Colors.red,
            child: const Text(
              '▶ PLAYING',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        // No pause/stop control
      ],
    );
  }
}

// Scenario 2 — good: video player that starts paused, user initiates playback
class _GoodVideoPlayer extends StatefulWidget {
  const _GoodVideoPlayer();

  @override
  State<_GoodVideoPlayer> createState() => _GoodVideoPlayerState();
}

class _GoodVideoPlayerState extends State<_GoodVideoPlayer> {
  bool _isPlaying = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 160,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(
            child: Icon(Icons.videocam, color: Colors.white30, size: 48),
          ),
        ),
        if (_isPlaying)
          Positioned(
            top: 8,
            left: 8,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              color: Colors.red,
              child: const Text(
                '▶ PLAYING',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        Positioned.fill(
          child: Center(
            child: Semantics(
              label: _isPlaying ? 'Pause video' : 'Play video',
              child: IconButton(
                onPressed: () =>
                    setState(() => _isPlaying = !_isPlaying),
                icon: Icon(
                  _isPlaying
                      ? Icons.pause_circle_outline
                      : Icons.play_circle_outline,
                  color: Colors.white,
                  size: 56,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

final List<DemoScenario> pauseStopHideDemos = [
  DemoScenario(
    title: 'Auto-playing audio with no controls',
    badWidget: (context) => const _BadAudioPlayer(),
    goodWidget: (context) => const _GoodAudioPlayer(),
    badCode: '''@override
void initState() {
  super.initState();
  // Audio begins immediately — user has no say
  _audioPlayer.play(AssetSource('audio/ambient.mp3'));
}
// No pause or stop button anywhere in the widget tree''',
    goodCode: '''// Audio starts paused — user initiates playback
bool _isPlaying = false;

Semantics(
  label: _isPlaying ? 'Pause audio' : 'Play audio',
  child: IconButton(
    onPressed: () {
      setState(() => _isPlaying = !_isPlaying);
      if (_isPlaying) {
        _audioPlayer.play(AssetSource('audio/ambient.mp3'));
      } else {
        _audioPlayer.pause();
      }
    },
    icon: Icon(_isPlaying
        ? Icons.pause_circle_filled
        : Icons.play_circle_filled),
  ),
)''',
    explanation:
        'WCAG 2.2.2 requires that audio playing automatically for more than '
        '3 seconds must have a mechanism to pause or stop it. Auto-playing '
        'audio is especially problematic for screen reader users — it '
        'competes directly with VoiceOver or TalkBack. Use the '
        'audioplayers package and start in a paused state; provide a clearly '
        'labelled play/pause button with a Semantics label so assistive '
        'technology announces it correctly.',
  ),
  DemoScenario(
    title: 'Auto-playing video with no controls',
    badWidget: (context) => const _BadVideoPlayer(),
    goodWidget: (context) => const _GoodVideoPlayer(),
    badCode: '''@override
void initState() {
  super.initState();
  _controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl))
    ..initialize().then((_) {
      setState(() {});
      _controller.play(); // Auto-plays immediately, no user action
    });
}
// No pause button rendered in the widget tree''',
    goodCode: '''// Initialise but do not call play() — user decides when to start
_controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl))
  ..initialize().then((_) => setState(() {}));

// Overlay a semantically labelled play/pause button
Semantics(
  label: _isPlaying ? 'Pause video' : 'Play video',
  child: IconButton(
    onPressed: () {
      setState(() => _isPlaying = !_isPlaying);
      _isPlaying ? _controller.play() : _controller.pause();
    },
    icon: Icon(_isPlaying
        ? Icons.pause_circle_outline
        : Icons.play_circle_outline),
  ),
)''',
    explanation:
        'Auto-playing video violates WCAG 2.2.2 when it runs for more than '
        '5 seconds with no stop mechanism. It is also disorienting for users '
        'with attention or cognitive disabilities. Use the video_player '
        'package and initialise the controller without calling play(); render '
        'a visible, keyboard-focusable play/pause button with a Semantics '
        'label. Muted auto-play (like a looping background preview) is more '
        'acceptable but should still offer a stop mechanism.',
  ),
];
