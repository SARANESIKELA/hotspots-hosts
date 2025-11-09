import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotspot_hosts/bloc/events/experience_selection_events.dart';
import 'package:hotspot_hosts/bloc/bloc/experience_selection_bloc.dart';
import 'package:hotspot_hosts/bloc/state/experience_state.dart';

class ExperiencesList extends StatefulWidget {
  const ExperiencesList({Key? key}) : super(key: key);

  @override
  _ExperiencesListState createState() => _ExperiencesListState();
}

class _ExperiencesListState extends State<ExperiencesList> {
  final ScrollController _sc = ScrollController();
  double _scrollOffset = 0.0;

  @override
  void initState() {
    super.initState();
    _sc.addListener(_onScroll);
  }

  void _onScroll() {
    // update and rebuild; for heavy lists, consider using ValueNotifier and RepaintBoundary
    setState(() => _scrollOffset = _sc.offset);
  }

  @override
  void dispose() {
    _sc.removeListener(_onScroll);
    _sc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sw = MediaQuery.of(context).size.width;
    final sh = MediaQuery.of(context).size.height;
    final cardWidth = sw * 0.32;
    final cardHeight = math.min(sh * 0.32, cardWidth * 2.8);

    final sidePadding = sw * 0.04;

    return BlocBuilder<ExperienceBloc, ExperienceState>(
      builder: (context, state) {
        if (state.loading)
          return const Center(child: CircularProgressIndicator());
        if (state.error != null)
          return Center(child: Text('Error: ${state.error}'));
        if (state.experiences.isEmpty)
          return const Center(child: Text('No experiences found.'));

        const double amplitude = 14.0; // max vertical offset in pixels
        const double frequency = 0.018; // how fast the wave changes with scroll
        const double phaseShift = 0.9; // spacing between peaks (per index)

        return SizedBox(
          height: cardHeight * 0.55,
          child: ListView.separated(
            controller: _sc,
            padding: EdgeInsets.symmetric(horizontal: sidePadding),
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: state.experiences.length,
            separatorBuilder: (_, __) => SizedBox(width: sw * 0.03),
            itemBuilder: (context, index) {
              final e = state.experiences[index];
              final selected = state.selectedIds.contains(e.id);

              // compute wave Y offset for this index based on scroll offset
              final double phase =
                  (index * phaseShift) + (_scrollOffset * frequency);
              final double dy = math.sin(phase) * amplitude;

              // For a bit of subtle rotation (optional)
              final double rotation = math.sin(phase) * 0.02; // small radians

              return Transform.translate(
                offset: Offset(0, dy),
                child: Transform.rotate(
                  angle: rotation,
                  child: _TicketCard(
                    experience: e,
                    selected: selected,
                    width: cardWidth,
                    height: cardHeight,
                    onTap: () => context.read<ExperienceBloc>().add(
                      ToggleExperienceSelection(e.id),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _TicketCard extends StatelessWidget {
  final dynamic experience;
  final bool selected;
  final double width;
  final double height;
  final VoidCallback onTap;

  const _TicketCard({
    Key? key,
    required this.experience,
    required this.selected,
    required this.width,
    required this.height,
    required this.onTap,
  }) : super(key: key);

  static const _greyscaleMatrix = <double>[
    0.2126, 0.7152, 0.0722, 0, 0, //
    0.2126, 0.7152, 0.0722, 0, 0, //
    0.2126, 0.7152, 0.0722, 0, 0, //
    0, 0, 0, 1, 0,
  ];

  @override
  Widget build(BuildContext context) {
    final borderRadius = width * 0.12;
    final innerPadding = width * 0.06;
    final checkSize = width * 0.24;
    final iconSize = width * 0.12;

    // Height portion used by the stamp image/frame at the top.
    // Tweak this ratio to match your Figma (0.48 - 0.68 recommended).
    final imageAreaRatio =
        0.48; // ~48% of total card height used by the image stamp
    final imageAreaHeight = height * imageAreaRatio;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        width: width,
        height: height,
        transform: Matrix4.identity()..scale(selected ? 1.06 : 1.0),
        child: Stack(
          children: [
            // Top image area clipped as rounded rectangle (no semicircles)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: imageAreaHeight,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(borderRadius),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(borderRadius),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(selected ? 0.45 : 0.20),
                        offset: const Offset(0, 6),
                        blurRadius: selected ? 18 : 10,
                      ),
                    ],
                  ),
                  child: ColorFiltered(
                    colorFilter: selected
                        ? const ColorFilter.mode(
                            Colors.transparent,
                            BlendMode.multiply,
                          )
                        : const ColorFilter.matrix(_greyscaleMatrix),
                    child:
                        experience.imageUrl != null &&
                            experience.imageUrl.isNotEmpty
                        ? Image.network(
                            experience.imageUrl,
                            fit: BoxFit.cover,
                            width: width,
                            height: imageAreaHeight,
                            errorBuilder: (c, e, s) =>
                                Container(color: Colors.grey.shade800),
                          )
                        : Container(color: Colors.grey.shade900),
                  ),
                ),
              ),
            ),

            // inner white border around the stamp/image area ONLY
            Positioned(
              top: innerPadding * 0.5,
              left: innerPadding,
              right: innerPadding,
              height: imageAreaHeight - innerPadding,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(
                  borderRadius - innerPadding,
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      borderRadius - innerPadding,
                    ),
                    border: Border.all(
                      color: selected ? Colors.white : Colors.white70,
                      width: selected ? 2.6 : 1.6,
                    ),
                  ),
                ),
              ),
            ),

            // circular selection indicator (top-right within the image area)
            Positioned(
              top: width * 0.06,
              right: width * 0.06,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 160),
                opacity: selected ? 1.0 : 0.95,
                child: Container(
                  width: checkSize,
                  height: checkSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected ? Colors.white : Colors.white60,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.18),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: Icon(
                    selected ? Icons.check : Icons.add,
                    size: iconSize,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
