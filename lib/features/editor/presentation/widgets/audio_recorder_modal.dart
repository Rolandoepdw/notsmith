import 'package:flutter/material.dart';
import 'package:notsmith/core/services/permissions_service.dart';

class AudioRecorderModal extends StatefulWidget {
  final Function(String filePath) onAudioSaved;

  const AudioRecorderModal({super.key, required this.onAudioSaved});

  @override
  State<AudioRecorderModal> createState() => _AudioRecorderModalState();
}

class _AudioRecorderModalState extends State<AudioRecorderModal> {
  bool _isRecording = false;
  bool _hasRecording = false;
  Duration _duration = Duration.zero;
  String? _recordingPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: DraggableScrollableSheet(
        initialChildSize: 0.5,
        minChildSize: 0.3,
        maxChildSize: 0.7,
        expand: false,
        builder: (context, scrollController) {
          return Container(
            decoration: const BoxDecoration(
              color: Color(0xFF1A1A1A),
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              border: Border(top: BorderSide(color: Color(0xFF252525), width: 1)),
            ),
            child: Column(
              children: [
                Container(margin: const EdgeInsets.only(top: 8), width: 40, height: 4, decoration: BoxDecoration(color: const Color(0xFF252525), borderRadius: BorderRadius.circular(2))),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Grabar Audio', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFFF5F5F5))),
                      IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
                    ],
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Recording indicator
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: _isRecording ? const Color(0xFFFFB4AB) : const Color(0xFF252525),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: Icon(_isRecording ? Icons.stop : Icons.mic, size: 32, color: _isRecording ? const Color(0xFF0D0D0D) : const Color(0xFF9E9E9E)),
                            onPressed: _toggleRecording,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(_formatDuration(_duration), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: Color(0xFFF5F5F5), fontFamily: 'JetBrainsMono')),
                        const SizedBox(height: 8),
                        Text(_isRecording ? 'Grabando...' : (_hasRecording ? 'Grabación completada' : 'Toca para grabar'), style: const TextStyle(fontSize: 14, color: Color(0xFF9E9E9E))),
                        if (_hasRecording) ...[
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              OutlinedButton.icon(
                                onPressed: _playPreview,
                                icon: const Icon(Icons.play_arrow),
                                label: const Text('Preview'),
                                style: OutlinedButton.styleFrom(side: const BorderSide(color: Color(0xFFE8754A)), foregroundColor: const Color(0xFFE8754A)),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: _hasRecording ? _saveRecording : null,
                        child: const Text('Guardar'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _toggleRecording() async {
    if (!_isRecording) {
      final hasPermission = await PermissionsService.requestMicrophonePermission();
      if (!hasPermission) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Permiso de micrófono denegado')));
        }
        return;
      }
      setState(() => _isRecording = true);
      // TODO: Start recording with `record` package
    } else {
      setState(() => _isRecording = false);
      // TODO: Stop recording and save file
      setState(() => _hasRecording = true);
    }
  }

  void _playPreview() {
    // TODO: Play recorded audio
  }

  void _saveRecording() {
    if (_recordingPath != null) {
      widget.onAudioSaved(_recordingPath!);
    }
    Navigator.pop(context);
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}
