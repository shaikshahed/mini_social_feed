import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

class CachedAutoVideo extends StatefulWidget {
  final String url;
  const CachedAutoVideo({super.key, required this.url});

  @override
  State<CachedAutoVideo> createState() => _CachedAutoVideoState();
}

class _CachedAutoVideoState extends State<CachedAutoVideo> {
  VideoPlayerController? _controller;
  bool _visible = false;
  bool _initializing = false;
  bool _error = false;

  @override
  void initState() {
    super.initState();
  }

  Future<File?> _tryCacheWithTimeout(String url,
      {Duration timeout = const Duration(seconds: 4)}) async {
    try {
      return await DefaultCacheManager().getSingleFile(url).timeout(timeout);
    } catch (_) {
      return null;
    }
  }

  Future<void> _prepareAndPlay() async {
    if (_controller != null || _initializing) return;
    _initializing = true;
    _error = false;

    try {
      final cached = await _tryCacheWithTimeout(widget.url);

      if (!mounted) return;

      if (cached != null) {
        _controller = VideoPlayerController.file(File(cached.path));
      } else {
        _controller = VideoPlayerController.networkUrl(Uri.parse(widget.url));
      }

      await _controller!.initialize();
      _controller!.setLooping(true);
      if (_visible) {
        await _controller!.play();
      }
      if (mounted) setState(() {});
    } catch (e) {
      print("Video load error: $e");
      _error = true;
      if (mounted) setState(() {});
    } finally {
      _initializing = false;
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.url),
      onVisibilityChanged: (info) {
        final isVisible = info.visibleFraction > 0.6;
        if (isVisible != _visible) {
          _visible = isVisible;
          if (_visible) {
            _prepareAndPlay();
            if (_controller != null && _controller!.value.isInitialized) {
              _controller!.play();
            }
          } else {
            if (_controller != null && _controller!.value.isInitialized) {
              _controller!.pause();
            }
          }
          if (mounted) setState(() {});
        }
      },
      child: AspectRatio(
        aspectRatio: _controller?.value.aspectRatio ?? 9 / 16,
        child: _error
            ? const Center(child: Icon(Icons.error, size: 40))
            : (_controller != null && _controller!.value.isInitialized
                ? VideoPlayer(_controller!)
                : const Center(child: CircularProgressIndicator())),
      ),
    );
  }
}