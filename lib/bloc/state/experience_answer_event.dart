class ExperienceAnswerState {
  final String text;
  final bool isRecordingAudio;
  final bool isRecordingVideo;
  final bool audioRecorded;
  final bool videoRecorded;
  final Duration recordingDuration;
  final List<double> waveformSamples; // 0..1 values for bars (live or saved)
  final String? audioFilePath; // stub path for saved audio
  final String? videoFilePath; // stub path for saved video

  ExperienceAnswerState({
    this.text = '',
    this.isRecordingAudio = false,
    this.isRecordingVideo = false,
    this.audioRecorded = false,
    this.videoRecorded = false,
    this.recordingDuration = Duration.zero,
    this.waveformSamples = const [],
    this.audioFilePath,
    this.videoFilePath,
  });

  ExperienceAnswerState copyWith({
    String? text,
    bool? isRecordingAudio,
    bool? isRecordingVideo,
    bool? audioRecorded,
    bool? videoRecorded,
    Duration? recordingDuration,
    List<double>? waveformSamples,
    String? audioFilePath,
    String? videoFilePath,
  }) {
    return ExperienceAnswerState(
      text: text ?? this.text,
      isRecordingAudio: isRecordingAudio ?? this.isRecordingAudio,
      isRecordingVideo: isRecordingVideo ?? this.isRecordingVideo,
      audioRecorded: audioRecorded ?? this.audioRecorded,
      videoRecorded: videoRecorded ?? this.videoRecorded,
      recordingDuration: recordingDuration ?? this.recordingDuration,
      waveformSamples: waveformSamples ?? this.waveformSamples,
      audioFilePath: audioFilePath ?? this.audioFilePath,
      videoFilePath: videoFilePath ?? this.videoFilePath,
    );
  }
}
