import 'package:dartz/dartz.dart';
import 'package:flutter_technical_test/core/error/failures.dart';
import 'package:flutter_technical_test/features/projects/domain/entities/project.dart';
import 'package:flutter_technical_test/features/projects/domain/repositories/projects_repository.dart';

class GetProjectsUseCase {
  const GetProjectsUseCase(this._repository);

  final ProjectsRepository _repository;

  Future<Either<Failure, List<Project>>> call() {
    return _repository.getProjects();
  }
}

class CreateProjectUseCase {
  const CreateProjectUseCase(this._repository);

  final ProjectsRepository _repository;

  Future<Either<Failure, Project>> call({required String name, required String description}) {
    return _repository.createProject(name: name, description: description);
  }
}

class UpdateProjectUseCase {
  const UpdateProjectUseCase(this._repository);

  final ProjectsRepository _repository;

  Future<Either<Failure, Project>> call(Project project) {
    return _repository.updateProject(project);
  }
}

class DeleteProjectUseCase {
  const DeleteProjectUseCase(this._repository);

  final ProjectsRepository _repository;

  Future<Either<Failure, Unit>> call(String id) {
    return _repository.deleteProject(id);
  }
}
