import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hotspot_hosts/bloc/events/experience_selection_events.dart';
import 'package:hotspot_hosts/bloc/bloc/experience_selection_bloc.dart';
import 'package:provider/provider.dart';

class NotesField extends StatefulWidget {
  const NotesField({Key? key}) : super(key: key);

  @override
  State<NotesField> createState() => NotesFieldState();
}

class NotesFieldState extends State<NotesField> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  static const int _maxChars = 250;
  bool _isFocused = false;

  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChanged);
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (!mounted) return;
    setState(() {
      _isFocused = _focusNode.hasFocus;
    });

    if (_focusNode.hasFocus) {
      _insertOverlay();
    } else {
      _removeOverlay();
    }
  }

  void _onChanged() {
    final text = _controller.text;
    // Send notes update to bloc
    try {
      context.read<ExperienceBloc>().add(UpdateNotes(text));
    } catch (_) {
      // In some test contexts the provider might not be available.
    }

    // enforce max char limit safely
    if (text.length > _maxChars) {
      // Preserve cursor location at max
      final truncated = text.substring(0, _maxChars);
      _controller.text = truncated;
      _controller.selection = TextSelection.collapsed(offset: _maxChars);
    }
  }

  void _insertOverlay() {
    if (_overlayEntry != null) return; // already inserted

    final overlay = Overlay.of(context);

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned.fill(
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            // Unfocus the TextField (this triggers _onFocusChange which removes overlay)
            FocusScope.of(context).unfocus();
          },
          // Empty container prevents pointer events from falling through.
          child: const SizedBox.expand(),
        ),
      ),
    );

    overlay.insert(_overlayEntry!);
  }

  void _removeOverlay() {
    if (_overlayEntry == null) return;
    try {
      _overlayEntry?.remove();
    } catch (_) {}
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _controller.removeListener(_onChanged);
    _controller.dispose();
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    _removeOverlay();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Colors: you can tweak the opacity values as desired
    final Color unfocusedFill = Colors.black.withOpacity(0.9);
    final Color focusedFill = Colors.grey.withOpacity(0.12);
    final BorderRadius borderRadius = BorderRadius.circular(8);

    return Theme(
      data: Theme.of(context).copyWith(
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: Colors.white,
          selectionColor: Color.fromARGB(150, 255, 255, 255),
          selectionHandleColor: Colors.white,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 8),
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              // Optional subtle shadow when focused
              boxShadow: _isFocused
                  ? [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              maxLines: 5,
              maxLength: _maxChars,
              maxLengthEnforcement: MaxLengthEnforcement.enforced,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Describe Your Perfect Hotspot Here...',
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
                filled: true,
                fillColor: _isFocused ? focusedFill : unfocusedFill,
                border: OutlineInputBorder(
                  borderRadius: borderRadius,
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: borderRadius,
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: borderRadius,
                  borderSide: BorderSide(
                    color: Colors.grey.withOpacity(0.5),
                    width: 1.0,
                  ),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                counterStyle: const TextStyle(color: Colors.white70),
              ),
              cursorColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
