import 'package:flutter/material.dart';
import 'package:hotspot_hosts/views/experience_answer/widgets/waveforn_bar.dart';

class RecordingAudioCard extends StatelessWidget {
  final Duration duration;
  final List<double> waveformSamples;
  final VoidCallback onCancel;
  final VoidCallback onStop;

  const RecordingAudioCard({
    Key? key,
    required this.duration,
    required this.waveformSamples,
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
              const Icon(Icons.mic, color: Color(0xFF7C66FF)),
              const SizedBox(width: 8),
              const Text(
                'Recording Audio...',
                style: TextStyle(color: Colors.white),
              ),
              const Spacer(),
              Text(
                _durStr(duration),
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(height: 36, child: WaveformBars(samples: waveformSamples)),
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
