import 'dart:async';
import 'dart:math' as math;
import 'package:hotspot_hosts/bloc/events/experience_answer_event.dart';
import 'package:hotspot_hosts/bloc/state/experience_answer_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExperienceAnswerBloc
    extends Bloc<ExperienceAnswerEvent, ExperienceAnswerState> {
  Timer? _recTimer;
  Timer? _waveTimer;
  final math.Random _rnd = math.Random();
  final int _waveSampleCount = 36; // number of bars to render

  ExperienceAnswerBloc() : super(ExperienceAnswerState()) {
    on<TextChanged>(_onTextChanged);
    on<StartAudioRecording>(_onStartAudioRecording);
    on<CancelAudioRecording>(_onCancelAudioRecording);
    on<StopAudioRecording>(_onStopAudioRecording);
    on<DeleteAudio>(_onDeleteAudio);
    on<StartVideoRecording>(_onStartVideoRecording);
    on<CancelVideoRecording>(_onCancelVideoRecording);
    on<StopVideoRecording>(_onStopVideoRecording);
    on<DeleteVideo>(_onDeleteVideo);
    on<SubmitAnswer>(_onSubmit);
  }

  void _onTextChanged(TextChanged e, Emitter<ExperienceAnswerState> emit) {
    emit(state.copyWith(text: e.text));
  }

  Future<void> _onStartAudioRecording(
    StartAudioRecording e,
    Emitter<ExperienceAnswerState> emit,
  ) async {
    // Stop any video recording simulation
    if (state.isRecordingVideo) {
      _stopVideoInternal();
    }

    // TODO: Integrate with real audio recording plugin here.
    // For UI demo we simulate recording duration and waveform sampling.

    _startWaveformGenerator();
    _startRecordingTimer();

    emit(
      state.copyWith(
        isRecordingAudio: true,
        recordingDuration: Duration.zero,
        waveformSamples: List<double>.filled(_waveSampleCount, 0.06),
      ),
    );
  }

  void _onCancelAudioRecording(
    CancelAudioRecording e,
    Emitter<ExperienceAnswerState> emit,
  ) {
    // Cancel recording: stop timers and discard waveform/time
    _stopWaveformGenerator();
    _stopRecordingTimer();

    emit(
      state.copyWith(
        isRecordingAudio: false,
        recordingDuration: Duration.zero,
        waveformSamples: const [],
      ),
    );

    // TODO: if using real recording plugin, stop & delete temp file here
  }

  Future<void> _onStopAudioRecording(
    StopAudioRecording e,
    Emitter<ExperienceAnswerState> emit,
  ) async {
    // Stop and mark recorded: create a stub path
    _stopWaveformGenerator();
    _stopRecordingTimer();

    // For demo we create a random waveform snapshot to represent saved audio
    final savedWave = List<double>.generate(
      _waveSampleCount,
      (_) => 0.15 + _rnd.nextDouble() * 0.7,
    );

    // TODO: Save recorded file path from actual recorder
    final fakePath =
        'local_audio_example_${DateTime.now().millisecondsSinceEpoch}.m4a';

    emit(
      state.copyWith(
        isRecordingAudio: false,
        audioRecorded: true,
        recordingDuration: state.recordingDuration,
        waveformSamples: savedWave,
        audioFilePath: fakePath,
      ),
    );
  }

  void _onDeleteAudio(DeleteAudio e, Emitter<ExperienceAnswerState> emit) {
    // Remove saved audio
    emit(
      state.copyWith(
        audioRecorded: false,
        audioFilePath: null,
        waveformSamples: const [],
        recordingDuration: Duration.zero,
      ),
    );

    // TODO: delete physical file if using actual storage
  }

  Future<void> _onStartVideoRecording(
    StartVideoRecording e,
    Emitter<ExperienceAnswerState> emit,
  ) async {
    // For demo, simulate video recording similar to audio
    if (state.isRecordingAudio) {
      _stopAudioInternal();
    }

    _startRecordingTimer();
    emit(
      state.copyWith(isRecordingVideo: true, recordingDuration: Duration.zero),
    );

    // TODO: open camera and record video using `camera` plugin
  }

  void _onCancelVideoRecording(
    CancelVideoRecording e,
    Emitter<ExperienceAnswerState> emit,
  ) {
    _stopRecordingTimer();
    emit(
      state.copyWith(isRecordingVideo: false, recordingDuration: Duration.zero),
    );
    // TODO: stop camera & delete temp
  }

  Future<void> _onStopVideoRecording(
    StopVideoRecording e,
    Emitter<ExperienceAnswerState> emit,
  ) async {
    _stopRecordingTimer();

    final fakeVideoPath =
        'local_video_example_${DateTime.now().millisecondsSinceEpoch}.mp4';

    // produce a tiny waveform to show as waveform in audio card? We'll show thumbnail
    emit(
      state.copyWith(
        isRecordingVideo: false,
        videoRecorded: true,
        videoFilePath: fakeVideoPath,
        recordingDuration: state.recordingDuration,
      ),
    );
  }

  void _onDeleteVideo(DeleteVideo e, Emitter<ExperienceAnswerState> emit) {
    emit(state.copyWith(videoRecorded: false, videoFilePath: null));
    // TODO: delete video file if needed
  }

  void _onSubmit(SubmitAnswer e, Emitter<ExperienceAnswerState> emit) {
    // handle final submit: send text, audioFilePath, videoFilePath etc.
    // For now we'll just print
    // ignore: avoid_print
    print(
      'Submitting answer: text=${state.text}, audio=${state.audioFilePath}, video=${state.videoFilePath}',
    );
  }

  // ---------------- waveform + recording timers (internal) ----------------
  void _startWaveformGenerator() {
    _waveTimer?.cancel();
    _waveTimer = Timer.periodic(const Duration(milliseconds: 120), (_) {
      // generate random moving samples
      final samples = List<double>.generate(
        _waveSampleCount,
        (i) => (0.08 + _rnd.nextDouble() * 0.9) * (0.6 + 0.4 * math.sin(i / 4)),
      );
      emit(state.copyWith(waveformSamples: samples));
    });
  }

  void _stopWaveformGenerator() {
    _waveTimer?.cancel();
    _waveTimer = null;
  }

  void _startRecordingTimer() {
    _recTimer?.cancel();
    var start = DateTime.now();
    _recTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      final dur = DateTime.now().difference(start);
      emit(state.copyWith(recordingDuration: dur));
    });
  }

  void _stopRecordingTimer() {
    _recTimer?.cancel();
    _recTimer = null;
  }

  // helpers to immediately stop (used if switching)
  void _stopAudioInternal() {
    _stopWaveformGenerator();
    _stopRecordingTimer();
  }

  void _stopVideoInternal() {
    _stopRecordingTimer();
  }

  @override
  Future<void> close() {
    _recTimer?.cancel();
    _waveTimer?.cancel();
    return super.close();
  }
}
