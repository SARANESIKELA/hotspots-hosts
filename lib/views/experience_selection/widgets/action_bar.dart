import 'package:flutter/material.dart';
import 'package:hotspot_hosts/bloc/events/experience_selection_events.dart';
import 'package:hotspot_hosts/bloc/bloc/experience_selection_bloc.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

class ActionsBar extends StatelessWidget {
  final VoidCallback? onNext;
  const ActionsBar({Key? key, this.onNext}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              if (onNext != null) onNext!();

              final bloc = context.read<ExperienceBloc>();
              bloc.add(SubmitSelection());

              final state = bloc.state;
              print(
                'NEXT pressed. Selected IDs: ${state.selectedIds.toList()}, Notes: "${state.notes}"',
              );

              Navigator.of(context).pushNamed('/next');
            },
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
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.45),
                    blurRadius: 10,
                    offset: const Offset(2, 3),
                  ),
                ],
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
      ],
    );
  }
}
