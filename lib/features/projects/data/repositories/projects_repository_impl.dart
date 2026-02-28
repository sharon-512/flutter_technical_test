import 'package:dartz/dartz.dart';
import 'package:flutter_technical_test/core/error/failures.dart';
import 'package:flutter_technical_test/features/projects/data/datasources/projects_local_data_source.dart';
import 'package:flutter_technical_test/features/projects/data/datasources/projects_remote_data_source.dart';
import 'package:flutter_technical_test/features/projects/data/models/project_model.dart';
import 'package:flutter_technical_test/features/projects/domain/entities/project.dart';
import 'package:flutter_technical_test/features/projects/domain/repositories/projects_repository.dart';

class ProjectsRepositoryImpl implements ProjectsRepository {
  ProjectsRepositoryImpl(this._remote, this._local);

  final ProjectsRemoteDataSource _remote;
  final ProjectsLocalDataSource _local;

  @override
  Future<Either<Failure, Project>> createProject({required String name, required String description}) async {
    try {
      final Project model = await _remote.createProject(name: name, description: description);
      final List<ProjectModel> current = await _remote.getProjects();
      await _local.save(current);
      return Right<Failure, Project>(model);
    } catch (error) {
      return Left<Failure, Project>(ServerFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteProject(String id) async {
    try {
      await _remote.deleteProject(id);
      final List<ProjectModel> current = await _remote.getProjects();
      await _local.save(current);
      return const Right<Failure, Unit>(unit);
    } catch (error) {
      return Left<Failure, Unit>(ServerFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Project>>> getProjects() async {
    try {
      final List<ProjectModel> remote = await _remote.getProjects();
      await _local.save(remote);
      return Right<Failure, List<Project>>(remote);
    } catch (error) {
      final List<ProjectModel> cached = await _local.read();
      if (cached.isNotEmpty) {
        return Right<Failure, List<Project>>(cached);
      }
      return Left<Failure, List<Project>>(ServerFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, Project>> updateProject(Project project) async {
    try {
      final ProjectModel model = ProjectModel.fromEntity(project);
      final Project updated = await _remote.updateProject(model);
      final List<ProjectModel> current = await _remote.getProjects();
      await _local.save(current);
      return Right<Failure, Project>(updated);
    } catch (error) {
      return Left<Failure, Project>(ServerFailure(error.toString()));
    }
  }
}
