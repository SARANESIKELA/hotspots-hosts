import 'dart:math' as math;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hotspot_hosts/bloc/events/experience_answer_event.dart';
import 'package:hotspot_hosts/bloc/bloc/experience_answer_bloc.dart';
import 'package:hotspot_hosts/bloc/state/experience_answer_event.dart';
import 'package:hotspot_hosts/views/experience_answer/widgets/recording_audio_card.dart';
import 'package:hotspot_hosts/views/experience_answer/widgets/recording_saved_audio_card.dart';
import 'package:hotspot_hosts/views/experience_answer/widgets/recording_video_card.dart';
import 'package:hotspot_hosts/views/experience_answer/widgets/save_video_card.dart';
import 'package:hotspot_hosts/widgets/appbar_progressive_indicator/%20wavy_progress_Indicator.dart';
import 'package:hotspot_hosts/widgets/bottom_bar/bottom_action_bar.dart';

class ExperienceAnswerScreen extends StatefulWidget {
  static Route route() =>
      MaterialPageRoute(builder: (_) => const ExperienceAnswerScreen());

  const ExperienceAnswerScreen({Key? key}) : super(key: key);

  @override
  State<ExperienceAnswerScreen> createState() => _ExperienceAnswerScreenState();
}

class _ExperienceAnswerScreenState extends State<ExperienceAnswerScreen>
    with SingleTickerProviderStateMixin {
  double progress = 0.32;
  static const double _step = 0.12;

  void advanceProgress() {
    setState(() {
      progress = math.min(1.0, progress + _step);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ExperienceAnswerBloc(),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: const Color(0xFF0F0F10),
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
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: SizedBox(
                        height: 48,
                        child: Center(
                          // Keep using your existing WavyProgressIndicator widget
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
                  IconButton(
                    icon: const Icon(Icons.close_rounded, color: Colors.white),
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                ],
              ),
            ),
          ),
          body: SafeArea(
            child: BlocBuilder<ExperienceAnswerBloc, ExperienceAnswerState>(
              builder: (context, state) {
                final bloc = context.read<ExperienceAnswerBloc>();

                // helper to detect if any recording card exists
                final bool hasRecordingCard =
                    state.isRecordingAudio ||
                    state.audioRecorded ||
                    state.isRecordingVideo ||
                    state.videoRecorded;

                return Column(
                  children: [
                    const SizedBox(height: 8),
                    // Animate overall size changes when cards appear/disappear
                    Expanded(
                      child: AnimatedSize(
                        duration: const Duration(milliseconds: 360),
                        curve: Curves.easeInOut,
                        alignment: Alignment.topCenter,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 8),
                              Text(
                                'Why do you want to host with us ?',
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 24,
                                  height: 30 / 24,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: -0.02 * 24,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Tell us about your intent and what motivates you to create experiences.',
                                style: GoogleFonts.spaceGrotesk(
                                  color: Colors.white.withOpacity(0.6),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 0.0,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 14),

                              // Text input area
                              Container(
                                constraints: const BoxConstraints(
                                  minHeight: 160,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.02),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.03),
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                child: ConstrainedBox(
                                  // allow the text field to expand, but keep a min height
                                  constraints: const BoxConstraints(
                                    minHeight: 160,
                                  ),
                                  child: TextField(
                                    maxLines: 8,
                                    maxLength: 600,
                                    style: const TextStyle(color: Colors.white),
                                    decoration: InputDecoration(
                                      counterStyle: const TextStyle(
                                        color: Colors.white54,
                                      ),
                                      hintText: 'Start typing here...',
                                      hintStyle: GoogleFonts.spaceGrotesk(
                                        fontSize: 16,
                                        height: 26 / 20,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: -0.2,
                                        color: Colors.white.withOpacity(0.6),
                                      ),

                                      border: InputBorder.none,
                                    ),
                                    onChanged: (txt) =>
                                        bloc.add(TextChanged(txt)),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 16),

                              // AnimatedSwitcher to animate card appearance
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 360),
                                transitionBuilder: (child, anim) {
                                  return FadeTransition(
                                    opacity: anim,
                                    child: SizeTransition(
                                      sizeFactor: anim,
                                      axisAlignment: -1.0,
                                      child: child,
                                    ),
                                  );
                                },
                                child: Column(
                                  key: ValueKey<bool>(hasRecordingCard),
                                  children: [
                                    if (state.isRecordingAudio)
                                      RecordingAudioCard(
                                        duration: state.recordingDuration,
                                        waveformSamples: state.waveformSamples,
                                        onCancel: () =>
                                            bloc.add(CancelAudioRecording()),
                                        onStop: () =>
                                            bloc.add(StopAudioRecording()),
                                      )
                                    else if (state.audioRecorded)
                                      SavedAudioCard(
                                        waveformSamples: state.waveformSamples,
                                        duration: state.recordingDuration,
                                        onDelete: () => bloc.add(DeleteAudio()),
                                      ),
                                    if (state.isRecordingVideo)
                                      RecordingVideoCard(
                                        duration: state.recordingDuration,
                                        onCancel: () =>
                                            bloc.add(CancelVideoRecording()),
                                        onStop: () =>
                                            bloc.add(StopVideoRecording()),
                                      )
                                    else if (state.videoRecorded)
                                      SavedVideoCard(
                                        duration: state.recordingDuration,
                                        onDelete: () => bloc.add(DeleteVideo()),
                                      ),
                                  ],
                                ),
                              ),
                              // add a small spacer so animated size has room
                              SizedBox(height: hasRecordingCard ? 8 : 0),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Bottom Action Bar (animated flow)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: BottomActionBar(
                        state: state,
                        bloc: bloc,
                        onNext: () {
                          advanceProgress();
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
