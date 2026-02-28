import 'package:dartz/dartz.dart';
import 'package:flutter_technical_test/core/error/failures.dart';
import 'package:flutter_technical_test/features/projects/domain/entities/project.dart';

abstract class ProjectsRepository {
  Future<Either<Failure, List<Project>>> getProjects();
  Future<Either<Failure, Project>> createProject({required String name, required String description});
  Future<Either<Failure, Project>> updateProject(Project project);
  Future<Either<Failure, Unit>> deleteProject(String id);
}
