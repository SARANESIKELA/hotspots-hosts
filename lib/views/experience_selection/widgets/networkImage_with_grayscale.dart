import 'package:flutter/material.dart';

class NetworkImageWithOptionalGrayscale extends StatelessWidget {
  final String url;
  final bool grayscale;

  const NetworkImageWithOptionalGrayscale({
    Key? key,
    required this.url,
    this.grayscale = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Using Image.network directly to avoid extra package requirements.
    // Apply grayscale using ColorFiltered with saturation matrix.
    return ColorFiltered(
      colorFilter: grayscale
          ? const ColorFilter.matrix(<double>[
              0.2126,
              0.7152,
              0.0722,
              0,
              0,
              0.2126,
              0.7152,
              0.0722,
              0,
              0,
              0.2126,
              0.7152,
              0.0722,
              0,
              0,
              0,
              0,
              0,
              1,
              0,
            ])
          : const ColorFilter.mode(Colors.transparent, BlendMode.multiply),
      child: Image.network(
        url,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          color: Colors.grey.shade300,
          child: const Center(
            child: Icon(Icons.broken_image, size: 48, color: Colors.black26),
          ),
        ),
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            color: Colors.grey.shade200,
            child: const Center(child: CircularProgressIndicator()),
          );
        },
      ),
    );
  }
}
