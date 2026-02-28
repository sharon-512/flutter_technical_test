import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_technical_test/features/projects/domain/entities/project.dart';
import 'package:flutter_technical_test/features/projects/domain/usecases/project_usecases.dart';

part 'projects_event.dart';
part 'projects_state.dart';

class ProjectsBloc extends Bloc<ProjectsEvent, ProjectsState> {
  ProjectsBloc({
    required GetProjectsUseCase getProjectsUseCase,
    required CreateProjectUseCase createProjectUseCase,
    required UpdateProjectUseCase updateProjectUseCase,
    required DeleteProjectUseCase deleteProjectUseCase,
  })  : _getProjectsUseCase = getProjectsUseCase,
        _createProjectUseCase = createProjectUseCase,
        _updateProjectUseCase = updateProjectUseCase,
        _deleteProjectUseCase = deleteProjectUseCase,
        super(const ProjectsState()) {
    on<ProjectsFetched>(_onFetched);
    on<ProjectCreated>(_onCreated);
    on<ProjectUpdated>(_onUpdated);
    on<ProjectDeleted>(_onDeleted);
    on<ProjectSelected>(_onSelected);
  }

  final GetProjectsUseCase _getProjectsUseCase;
  final CreateProjectUseCase _createProjectUseCase;
  final UpdateProjectUseCase _updateProjectUseCase;
  final DeleteProjectUseCase _deleteProjectUseCase;

  Future<void> _onFetched(ProjectsFetched event, Emitter<ProjectsState> emit) async {
    emit(state.copyWith(status: ProjectsStatus.loading));
    final result = await _getProjectsUseCase();
    result.fold(
      (failure) => emit(state.copyWith(status: ProjectsStatus.failure, errorMessage: failure.message)),
      (projects) => emit(
        state.copyWith(
          status: ProjectsStatus.success,
          projects: projects,
          selectedProjectId: projects.isNotEmpty ? projects.first.id : null,
          errorMessage: null,
        ),
      ),
    );
  }

  Future<void> _onCreated(ProjectCreated event, Emitter<ProjectsState> emit) async {
    emit(state.copyWith(status: ProjectsStatus.loading));
    final result = await _createProjectUseCase(name: event.name, description: event.description);
    result.fold(
      (failure) => emit(state.copyWith(status: ProjectsStatus.failure, errorMessage: failure.message)),
      (_) => add(const ProjectsFetched()),
    );
  }

  Future<void> _onUpdated(ProjectUpdated event, Emitter<ProjectsState> emit) async {
    emit(state.copyWith(status: ProjectsStatus.loading));
    final result = await _updateProjectUseCase(event.project);
    result.fold(
      (failure) => emit(state.copyWith(status: ProjectsStatus.failure, errorMessage: failure.message)),
      (_) => add(const ProjectsFetched()),
    );
  }

  Future<void> _onDeleted(ProjectDeleted event, Emitter<ProjectsState> emit) async {
    emit(state.copyWith(status: ProjectsStatus.loading));
    final result = await _deleteProjectUseCase(event.id);
    result.fold(
      (failure) => emit(state.copyWith(status: ProjectsStatus.failure, errorMessage: failure.message)),
      (_) => add(const ProjectsFetched()),
    );
  }

  void _onSelected(ProjectSelected event, Emitter<ProjectsState> emit) {
    emit(state.copyWith(selectedProjectId: event.projectId));
  }
}
