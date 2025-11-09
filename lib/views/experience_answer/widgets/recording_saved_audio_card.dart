import 'package:flutter/material.dart';
import 'package:hotspot_hosts/views/experience_answer/widgets/waveforn_bar.dart';

class SavedAudioCard extends StatelessWidget {
  final List<double> waveformSamples;
  final Duration duration;
  final VoidCallback onDelete;

  const SavedAudioCard({
    Key? key,
    required this.waveformSamples,
    required this.duration,
    required this.onDelete,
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
      child: Row(
        children: [
          // Play icon (playback optional)
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.04),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.play_arrow, color: Color(0xFF7C66FF)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Audio Recorded • ${_durStr(duration)}',
                  style: const TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 36,
                  child: WaveformBars(samples: waveformSamples),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline, color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
