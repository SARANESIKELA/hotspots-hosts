import 'package:hotspot_hosts/model/experience_model.dart';

class ExperienceState {
  final bool loading;
  final String? error;
  final List<Experience> experiences;
  final Set<int> selectedIds;
  final String notes;

  ExperienceState({
    required this.loading,
    required this.experiences,
    required this.selectedIds,
    required this.notes,
    this.error,
  });

  factory ExperienceState.initial() => ExperienceState(
    loading: false,
    experiences: [],
    selectedIds: <int>{},
    notes: '',
    error: null,
  );

  ExperienceState copyWith({
    bool? loading,
    String? error,
    List<Experience>? experiences,
    Set<int>? selectedIds,
    String? notes,
  }) {
    return ExperienceState(
      loading: loading ?? this.loading,
      experiences: experiences ?? this.experiences,
      selectedIds: selectedIds ?? this.selectedIds,
      notes: notes ?? this.notes,
      error: error,
    );
  }
}
