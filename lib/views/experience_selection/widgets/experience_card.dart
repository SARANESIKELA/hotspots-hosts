import 'package:flutter/material.dart';
import 'package:hotspot_hosts/bloc/events/experience_selection_events.dart';
import 'package:hotspot_hosts/bloc/bloc/experience_selection_bloc.dart';
import 'package:hotspot_hosts/model/experience_model.dart';
import 'package:hotspot_hosts/views/experience_selection/widgets/networkImage_with_grayscale.dart';
import 'package:provider/provider.dart';

class ExperienceCard extends StatelessWidget {
  final Experience experience;
  final bool selected;

  const ExperienceCard({
    Key? key,
    required this.experience,
    required this.selected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.read<ExperienceBloc>().add(
        ToggleExperienceSelection(experience.id),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background image with grayscale filter when unselected
            if (experience.imageUrl.isNotEmpty)
              NetworkImageWithOptionalGrayscale(
                url: experience.imageUrl,
                grayscale: !selected,
              ),

            // Overlay gradient for readability
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.45), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),

            // Content
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    experience.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    experience.tagline,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            // Selected indicator
            Positioned(
              top: 8,
              right: 8,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: selected ? 36 : 32,
                height: selected ? 36 : 32,
                decoration: BoxDecoration(
                  color: selected
                      ? Colors.greenAccent.withOpacity(0.9)
                      : Colors.white70,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  selected ? Icons.check : Icons.add,
                  size: 20,
                  color: selected ? Colors.black : Colors.black54,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
