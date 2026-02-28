part of 'projects_bloc.dart';

sealed class ProjectsEvent extends Equatable {
  const ProjectsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class ProjectsFetched extends ProjectsEvent {
  const ProjectsFetched();
}

class ProjectCreated extends ProjectsEvent {
  const ProjectCreated({required this.name, required this.description});
  final String name;
  final String description;

  @override
  List<Object?> get props => <Object?>[name, description];
}

class ProjectUpdated extends ProjectsEvent {
  const ProjectUpdated(this.project);
  final Project project;

  @override
  List<Object?> get props => <Object?>[project];
}

class ProjectDeleted extends ProjectsEvent {
  const ProjectDeleted(this.id);
  final String id;

  @override
  List<Object?> get props => <Object?>[id];
}

class ProjectSelected extends ProjectsEvent {
  const ProjectSelected(this.projectId);
  final String projectId;

  @override
  List<Object?> get props => <Object?>[projectId];
}
