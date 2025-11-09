abstract class ExperienceAnswerEvent {}

class TextChanged extends ExperienceAnswerEvent {
  final String text;
  TextChanged(this.text);
}

class StartAudioRecording extends ExperienceAnswerEvent {}

class CancelAudioRecording extends ExperienceAnswerEvent {}

class StopAudioRecording extends ExperienceAnswerEvent {}

class DeleteAudio extends ExperienceAnswerEvent {}

class StartVideoRecording extends ExperienceAnswerEvent {}

class CancelVideoRecording extends ExperienceAnswerEvent {}

class StopVideoRecording extends ExperienceAnswerEvent {}

class DeleteVideo extends ExperienceAnswerEvent {}

class SubmitAnswer extends ExperienceAnswerEvent {}
