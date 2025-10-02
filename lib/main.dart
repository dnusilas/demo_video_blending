import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() => runApp(const VideoApp());

/// Stateful widget to fetch and then display video content.
class VideoApp extends StatefulWidget {
  const VideoApp({super.key});

  @override
  VideoAppState createState() => VideoAppState();
}

class VideoAppState extends State<VideoApp> {
  late VideoPlayerController _controller;
  BlendMode _currentBlendMode = BlendMode.screen;
  int _blendModeIndex = 0;

  final List<BlendMode> _blendModes = [
    BlendMode.screen,
    BlendMode.overlay,
    BlendMode.colorDodge,
    BlendMode.lighten,
    BlendMode.multiply,
    BlendMode.softLight,
    BlendMode.exclusion,
  ];

  final List<String> _blendModeNames = [
    'Screen',
    'Overlay',
    'Color Dodge',
    'Lighten',
    'Multiply',
    'Soft Light',
    'Exclusion',
  ];

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(
        Uri.parse('https://www.pexels.com/download/video/4154929/'))
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
        setState(() {});
      });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Video Demo',
      home: Scaffold(
        body: Container(
          color: const Color(0xFF090C16),
          child: Center(
            child: _controller.value.isInitialized
                ? AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Stack(
                        children: [
                          // Video player with blend mode
                          ColorFiltered(
                            colorFilter: ColorFilter.mode(
                              const Color(0xFF090C16),
                              _currentBlendMode,
                            ),
                            child: VideoPlayer(_controller),
                          ),
                        ],
                      ),
                    ),
                  )
                : Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF6A11CB),
                          Color(0xFF2575FC),
                        ],
                      ),
                    ),
                    child: const Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ),
                    ),
                  ),
          ),
        ),
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            // Blend mode toggle button
            FloatingActionButton(
              onPressed: () {
                setState(() {
                  _blendModeIndex = (_blendModeIndex + 1) % _blendModes.length;
                  _currentBlendMode = _blendModes[_blendModeIndex];
                });
                // Show blend mode name in debug console instead of SnackBar
                debugPrint('Blend Mode: ${_blendModeNames[_blendModeIndex]}');
              },
              backgroundColor: const Color(0xFF2575FC),
              heroTag: "blendMode",
              child: const Icon(
                Icons.palette,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            // Play/Pause button
            FloatingActionButton(
              onPressed: () {
                setState(() {
                  _controller.value.isPlaying
                      ? _controller.pause()
                      : _controller.play();
                });
              },
              backgroundColor: const Color(0xFF6A11CB),
              heroTag: "playPause",
              child: Icon(
                _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
