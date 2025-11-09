import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:hotspot_hosts/bloc/events/experience_selection_events.dart';
import 'package:hotspot_hosts/bloc/bloc/experience_selection_bloc.dart';
import 'package:hotspot_hosts/repository/experience_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hotspot_hosts/views/experience_selection/widgets/action_bar.dart';
import 'package:hotspot_hosts/views/experience_selection/widgets/experiences_list.dart';
import 'package:hotspot_hosts/views/experience_selection/widgets/notes_field.dart';
import 'package:hotspot_hosts/widgets/appbar_progressive_indicator/%20wavy_progress_Indicator.dart';

class ExperienceSelectionScreen extends StatefulWidget {
  static Route route() =>
      MaterialPageRoute(builder: (_) => ExperienceSelectionScreen());

  final ExperiencesRepository repository;

  ExperienceSelectionScreen({Key? key, ExperiencesRepository? repository})
    : repository = repository ?? ExperiencesRepository(),
      super(key: key);

  @override
  State<ExperienceSelectionScreen> createState() =>
      _ExperienceSelectionScreenState();
}

class _ExperienceSelectionScreenState extends State<ExperienceSelectionScreen> {
  // initial progress (0..1)
  double progress = 0.32;

  // amount to advance each time Next is pressed
  static const double _step = 0.12;

  void advanceProgress() {
    setState(() {
      progress = math.min(1.0, progress + _step);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          ExperienceBloc(repository: widget.repository)..add(LoadExperiences()),
      child: SafeArea(
        child: Scaffold(
          extendBodyBehindAppBar: true,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(72),
            child: Container(
              color: Colors.black.withOpacity(0.9),
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 8.0,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Back Arrow
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      Navigator.of(context).maybePop();
                    },
                  ),

                  // Wavy Progress Indicator (expanded)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: SizedBox(
                        height: 48,
                        child: Center(
                          child: WavyProgressIndicator(
                            progress: progress,
                            height: 18.0,
                            filledColor: const Color(0xFF7C66FF),
                            baseColor: const Color(0xFF2E2E2E),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Close button
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white),
                    onPressed: () {
                      Navigator.of(context).maybePop();
                    },
                  ),
                ],
              ),
            ),
          ),
          body: SafeArea(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/screen_bg.png'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Spacer(),
                    Text(
                      "What Kind Of Experience Do You Want to Host?",
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 24,
                        height: 30 / 24,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -0.02 * 24,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const ExperiencesList(),
                    const SizedBox(height: 16),
                    NotesField(),
                    const SizedBox(height: 12),
                    // pass the advance callback into ActionsBar:
                    ActionsBar(
                      onNext: () {
                        // first advance progress
                        advanceProgress();
                        // you can also persist the progress to bloc here if needed
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
