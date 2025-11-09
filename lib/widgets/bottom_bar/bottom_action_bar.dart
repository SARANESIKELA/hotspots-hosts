import 'package:flutter/material.dart';
import 'package:hotspot_hosts/bloc/events/experience_answer_event.dart';
import 'package:hotspot_hosts/bloc/bloc/experience_answer_bloc.dart';
import 'package:hotspot_hosts/bloc/state/experience_answer_event.dart';
import 'package:hotspot_hosts/views/experience_answer/widgets/record_icon_button.dart.dart';
import 'package:google_fonts/google_fonts.dart';

class BottomActionBar extends StatelessWidget {
  final ExperienceAnswerState state;
  final ExperienceAnswerBloc bloc;
  final VoidCallback onNext;

  const BottomActionBar({
    Key? key,
    required this.state,
    required this.bloc,
    required this.onNext,
  }) : super(key: key);

  bool get _hasAnyRecordingCard =>
      state.isRecordingAudio ||
      state.audioRecorded ||
      state.isRecordingVideo ||
      state.videoRecorded;

  @override
  Widget build(BuildContext context) {
    // timings & curves
    const dur = Duration(milliseconds: 320);
    const curve = Curves.easeInOut;

    return AnimatedContainer(
      duration: dur,
      curve: curve,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      child: Row(
        children: [
          // Left area: record buttons (they shrink / fade when a recording card is visible)
          AnimatedOpacity(
            duration: dur,
            opacity: _hasAnyRecordingCard ? 0.0 : 1.0,
            curve: curve,
            child: AnimatedContainer(
              duration: dur,
              width: _hasAnyRecordingCard ? 8.0 : 180.0,
              curve: curve,
              child: Row(
                children: [
                  if (!state.audioRecorded)
                    RecordIconButton(
                      icon: Icons.mic_none,
                      label: 'Audio',
                      onTap: () {
                        if (state.isRecordingAudio) {
                          bloc.add(StopAudioRecording());
                        } else {
                          bloc.add(StartAudioRecording());
                        }
                      },
                    )
                  else
                    const SizedBox(width: 56),

                  const SizedBox(width: 10),

                  // Video button or placeholder
                  if (!state.videoRecorded)
                    RecordIconButton(
                      icon: Icons.videocam_outlined,
                      label: 'Video',
                      onTap: () {
                        if (state.isRecordingVideo) {
                          bloc.add(StopVideoRecording());
                        } else {
                          bloc.add(StartVideoRecording());
                        }
                      },
                    )
                  else
                    const SizedBox(width: 56),
                ],
              ),
            ),
          ),

          // When record buttons are collapsed, we still want a small left gap
          if (_hasAnyRecordingCard) const SizedBox(width: 8),

          // Flexible area so the Next button can align center or right
          Expanded(
            child: AnimatedAlign(
              duration: dur,
              curve: curve,
              alignment: _hasAnyRecordingCard
                  ? Alignment.center
                  : Alignment.centerRight,
              child: AnimatedContainer(
                duration: dur,
                curve: curve,
                width: _hasAnyRecordingCard ? 320 : 160,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    backgroundColor: Color(0xFF0F0F10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(color: Colors.white.withOpacity(0.06)),
                    ),
                  ),
                  onPressed: () {
                    bloc.add(SubmitAnswer());
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Answer submitted (demo)')),
                    );
                    onNext();
                  },
                  // simplified and corrected child hierarchy (no const Row with non-const children)
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF2C2C2C), // dark gray
                          Color(0xFF1A1A1A), // deeper gray
                        ],
                      ),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                        width: 1.2,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 16.0,
                        horizontal: 8.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Next',
                            style: GoogleFonts.spaceGrotesk(
                              textStyle: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                height: 20 / 16, // line height ratio
                                fontWeight: FontWeight.w400, // Regular
                                letterSpacing: 0,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
