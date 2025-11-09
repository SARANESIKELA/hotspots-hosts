import 'package:flutter/material.dart';

class SavedVideoCard extends StatelessWidget {
  final Duration duration;
  final VoidCallback onDelete;

  const SavedVideoCard({
    Key? key,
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
          // thumbnail stub
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(Icons.play_arrow, color: Colors.white70),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Video Recorded • ${_durStr(duration)}',
              style: const TextStyle(color: Colors.white),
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
