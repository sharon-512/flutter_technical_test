import 'package:dartz/dartz.dart';
import 'package:flutter_technical_test/core/error/failures.dart';
import 'package:flutter_technical_test/features/tasks/domain/entities/task_item.dart';

abstract class TasksRepository {
  Future<Either<Failure, List<TaskItem>>> getTasks(String projectId);
  Future<Either<Failure, TaskItem>> upsertTask(TaskItem task);
  Future<Either<Failure, TaskItem>> moveTask({required String taskId, required TaskStatus status});
  Future<Either<Failure, Unit>> deleteTask(String taskId);
  Future<Either<Failure, TaskItem>> addComment({required String taskId, required TaskComment comment});
}
