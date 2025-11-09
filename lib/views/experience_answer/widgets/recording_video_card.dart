import 'package:flutter/material.dart';

class RecordingVideoCard extends StatelessWidget {
  final Duration duration;
  final VoidCallback onCancel;
  final VoidCallback onStop;

  const RecordingVideoCard({
    Key? key,
    required this.duration,
    required this.onCancel,
    required this.onStop,
  }) : super(key: key);

  String _durStr(Duration d) {
    final mm = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final ss = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mm:$ss';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withOpacity(0.04)),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.videocam, color: Colors.white70),
              const SizedBox(width: 8),
              const Text(
                'Recording Video...',
                style: TextStyle(color: Colors.white),
              ),
              const Spacer(),
              Text(
                _durStr(duration),
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // recording preview placeholder
          Container(
            height: 96,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.35),
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: const Icon(Icons.videocam, color: Colors.white24, size: 36),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              TextButton.icon(
                onPressed: onCancel,
                icon: const Icon(Icons.close, color: Colors.white70),
                label: const Text(
                  'Cancel',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: onStop,
                icon: const Icon(Icons.check),
                label: const Text('Stop'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7C66FF),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
