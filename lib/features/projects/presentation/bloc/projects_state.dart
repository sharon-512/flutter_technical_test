part of 'projects_bloc.dart';

enum ProjectsStatus { initial, loading, success, failure }

class ProjectsState extends Equatable {
  const ProjectsState({
    this.status = ProjectsStatus.initial,
    this.projects = const <Project>[],
    this.selectedProjectId,
    this.errorMessage,
  });

  final ProjectsStatus status;
  final List<Project> projects;
  final String? selectedProjectId;
  final String? errorMessage;

  ProjectsState copyWith({
    ProjectsStatus? status,
    List<Project>? projects,
    String? selectedProjectId,
    String? errorMessage,
  }) {
    return ProjectsState(
      status: status ?? this.status,
      projects: projects ?? this.projects,
      selectedProjectId: selectedProjectId ?? this.selectedProjectId,
      errorMessage: errorMessage,
    );
  }

  Project? get selected {
    final String? id = selectedProjectId;
    if (id == null) {
      return null;
    }
    for (final Project p in projects) {
      if (p.id == id) {
        return p;
      }
    }
    return null;
  }

  @override
  List<Object?> get props => <Object?>[status, projects, selectedProjectId, errorMessage];
}
