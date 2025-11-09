abstract class ExperienceEvent {}

class LoadExperiences extends ExperienceEvent {}

class ToggleExperienceSelection extends ExperienceEvent {
  final int id;
  ToggleExperienceSelection(this.id);
}

class UpdateNotes extends ExperienceEvent {
  final String notes;
  UpdateNotes(this.notes);
}

class SubmitSelection extends ExperienceEvent {}
