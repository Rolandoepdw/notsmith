import 'dart:io';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class AudioPlayerWidget extends StatefulWidget {
  final String assetId;
  final String src;
  final String? noteId;

  const AudioPlayerWidget({
    super.key,
    required this.assetId,
    required this.src,
    this.noteId,
  });

  @override
  State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<AudioPlayerWidget> {
  final AudioPlayer _player = AudioPlayer();
  bool _isPlaying = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _initAudio();
  }

  Future<void> _initAudio() async {
    try {
      String filePath = widget.src;
      if (!widget.src.startsWith('/')) {
        filePath = await _resolvePath();
      }
      
      final file = File(filePath);
      if (!file.existsSync()) {
        setState(() { _isLoading = false; _error = 'Audio not found'; });
        return;
      }

      await _player.setFilePath(filePath);
      _player.durationStream.listen((d) {
        if (mounted) setState(() => _duration = d ?? Duration.zero);
      });
      _player.positionStream.listen((pos) {
        if (mounted) setState(() => _position = pos);
      });
      _player.playerStateStream.listen((state) {
        if (mounted) setState(() => _isPlaying = state.playing);
      });
      
      setState(() => _isLoading = false);
    } catch (e) {
      print('[AudioPlayer] error: $e');
      setState(() { _isLoading = false; _error = 'Error loading audio'; });
    }
  }

  Future<String> _resolvePath() async {
    final filename = p.basename(widget.src);
    
    // If noteId provided, try exact paths
    if (widget.noteId != null && widget.noteId!.isNotEmpty) {
      final appDir = await getApplicationDocumentsDirectory();
      final paths = [
        p.join(appDir.path, 'notes', widget.noteId!, 'assets', 'audio', filename),
        p.join(appDir.path, 'notes', widget.noteId!, 'assets', 'images', filename),
        p.join(appDir.path, 'notes', widget.noteId!, filename),
      ];
      for (final path in paths) {
        print('[AudioPlayer] checking: $path, exists=${File(path).existsSync()}');
        if (File(path).existsSync()) return path;
      }
    }
    
    // Search recursively in notes directory
    final appDir = await getApplicationDocumentsDirectory();
    final notesDir = Directory(p.join(appDir.path, 'notes'));
    if (await notesDir.exists()) {
      try {
        await for (final entity in notesDir.list(recursive: true)) {
          if (entity.path.endsWith(filename)) {
            print('[AudioPlayer] found at: ${entity.path}');
            return entity.path;
          }
        }
      } catch (_) {}
    }
    
    // Fallback
    return p.join(appDir.path, widget.src);
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: const Color(0xFF252525)),
        ),
        child: const Row(children: [
          SizedBox(width: 48, height: 48, child: Center(child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFFE8754A)))),
          SizedBox(width: 12),
          Text('Loading audio...', style: TextStyle(color: Color(0xFF9E9E9E), fontSize: 12)),
        ]),
      );
    }

    if (_error != null) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: const Color(0xFF252525)),
        ),
        child: Row(children: [
          const Icon(Icons.error_outline, color: Color(0xFFFFB4AB), size: 24),
          const SizedBox(width: 8),
          Text(_error!, style: const TextStyle(color: Color(0xFFFFB4AB), fontSize: 12)),
        ]),
      );
    }

    final progress = _duration.inMilliseconds > 0
        ? _position.inMilliseconds / _duration.inMilliseconds
        : 0.0;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFF252525)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () async {
              if (_isPlaying) {
                await _player.pause();
              } else {
                await _player.play();
              }
            },
            child: Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(color: Color(0xFFE8754A), shape: BoxShape.circle),
              child: Icon(_isPlaying ? Icons.pause : Icons.play_arrow, color: const Color(0xFF0D0D0D)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Audio', style: TextStyle(fontSize: 12, color: Color(0xFF9E9E9E))),
                    Text(
                      '${_formatDuration(_position)} / ${_formatDuration(_duration)}',
                      style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E), fontFamily: 'JetBrainsMono'),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: const Color(0xFF252525),
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFE8754A)),
                    minHeight: 4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
