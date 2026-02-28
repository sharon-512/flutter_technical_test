import 'package:dartz/dartz.dart';
import 'package:flutter_technical_test/core/error/failures.dart';
import 'package:flutter_technical_test/features/tasks/data/datasources/tasks_local_data_source.dart';
import 'package:flutter_technical_test/features/tasks/data/datasources/tasks_remote_data_source.dart';
import 'package:flutter_technical_test/features/tasks/data/models/task_model.dart';
import 'package:flutter_technical_test/features/tasks/domain/entities/task_item.dart';
import 'package:flutter_technical_test/features/tasks/domain/repositories/tasks_repository.dart';

class TasksRepositoryImpl implements TasksRepository {
  TasksRepositoryImpl(this._remote, this._local);

  final TasksRemoteDataSource _remote;
  final TasksLocalDataSource _local;

  @override
  Future<Either<Failure, TaskItem>> addComment({required String taskId, required TaskComment comment}) async {
    try {
      final TaskItem updated = await _remote.addComment(taskId: taskId, comment: comment);
      final List<TaskModel> tasks = await _remote.getTasks(updated.projectId);
      await _local.save(updated.projectId, tasks);
      return Right<Failure, TaskItem>(updated);
    } catch (error) {
      return Left<Failure, TaskItem>(ServerFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteTask(String taskId) async {
    try {
      await _remote.deleteTask(taskId);
      return const Right<Failure, Unit>(unit);
    } catch (error) {
      return Left<Failure, Unit>(ServerFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TaskItem>>> getTasks(String projectId) async {
    try {
      final List<TaskModel> tasks = await _remote.getTasks(projectId);
      await _local.save(projectId, tasks);
      return Right<Failure, List<TaskItem>>(tasks);
    } catch (error) {
      final List<TaskModel> cached = await _local.read(projectId);
      if (cached.isNotEmpty) {
        return Right<Failure, List<TaskItem>>(cached);
      }
      return Left<Failure, List<TaskItem>>(ServerFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, TaskItem>> moveTask({required String taskId, required TaskStatus status}) async {
    try {
      final TaskItem updated = await _remote.moveTask(taskId: taskId, status: status);
      final List<TaskModel> tasks = await _remote.getTasks(updated.projectId);
      await _local.save(updated.projectId, tasks);
      return Right<Failure, TaskItem>(updated);
    } catch (error) {
      return Left<Failure, TaskItem>(ServerFailure(error.toString()));
    }
  }

  @override
  Future<Either<Failure, TaskItem>> upsertTask(TaskItem task) async {
    try {
      final TaskItem updated = await _remote.upsertTask(TaskModel.fromEntity(task));
      final List<TaskModel> tasks = await _remote.getTasks(updated.projectId);
      await _local.save(updated.projectId, tasks);
      return Right<Failure, TaskItem>(updated);
    } catch (error) {
      return Left<Failure, TaskItem>(ServerFailure(error.toString()));
    }
  }
}
