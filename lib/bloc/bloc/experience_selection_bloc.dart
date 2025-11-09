import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotspot_hosts/bloc/events/experience_selection_events.dart';
import 'package:hotspot_hosts/bloc/state/experience_state.dart';
import 'package:hotspot_hosts/repository/experience_repo.dart';

class ExperienceBloc extends Bloc<ExperienceEvent, ExperienceState> {
  final ExperiencesRepository repository;

  ExperienceBloc({required this.repository})
    : super(ExperienceState.initial()) {
    on<LoadExperiences>(_onLoadExperiences);
    on<ToggleExperienceSelection>(_onToggle);
    on<UpdateNotes>(_onUpdateNotes);
    on<SubmitSelection>(_onSubmitSelection);
  }

  Future<void> _onLoadExperiences(
    LoadExperiences event,
    Emitter<ExperienceState> emit,
  ) async {
    emit(state.copyWith(loading: true, error: null));
    try {
      final items = await repository.fetchExperiences();
      emit(state.copyWith(loading: false, experiences: items));
    } catch (e) {
      emit(state.copyWith(loading: false, error: e.toString()));
    }
  }

  void _onToggle(
    ToggleExperienceSelection event,
    Emitter<ExperienceState> emit,
  ) {
    final newSet = Set<int>.from(state.selectedIds);
    if (newSet.contains(event.id))
      newSet.remove(event.id);
    else
      newSet.add(event.id);
    emit(state.copyWith(selectedIds: newSet));
  }

  void _onUpdateNotes(UpdateNotes event, Emitter<ExperienceState> emit) {
    emit(state.copyWith(notes: event.notes));
  }

  void _onSubmitSelection(
    SubmitSelection event,
    Emitter<ExperienceState> emit,
  ) {
    // For now just log — real submission would call an API or similar
    // final payload = {
    //   'selected_experience_ids': state.selectedIds.toList(),
    //   'notes': state.notes,
    // };
    // Print to console
    // ignore: avoid_print
    print('Experience selection submitted: \$payload');
    // You may navigate from the UI after this event.
  }
}
