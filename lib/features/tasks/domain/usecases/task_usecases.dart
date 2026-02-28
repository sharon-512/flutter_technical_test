import 'package:dartz/dartz.dart';
import 'package:flutter_technical_test/core/error/failures.dart';
import 'package:flutter_technical_test/features/tasks/domain/entities/task_item.dart';
import 'package:flutter_technical_test/features/tasks/domain/repositories/tasks_repository.dart';

class GetTasksUseCase {
  const GetTasksUseCase(this._repository);
  final TasksRepository _repository;
  Future<Either<Failure, List<TaskItem>>> call(String projectId) => _repository.getTasks(projectId);
}

class UpsertTaskUseCase {
  const UpsertTaskUseCase(this._repository);
  final TasksRepository _repository;
  Future<Either<Failure, TaskItem>> call(TaskItem task) => _repository.upsertTask(task);
}

class MoveTaskUseCase {
  const MoveTaskUseCase(this._repository);
  final TasksRepository _repository;
  Future<Either<Failure, TaskItem>> call({required String taskId, required TaskStatus status}) {
    return _repository.moveTask(taskId: taskId, status: status);
  }
}

class DeleteTaskUseCase {
  const DeleteTaskUseCase(this._repository);
  final TasksRepository _repository;
  Future<Either<Failure, Unit>> call(String taskId) => _repository.deleteTask(taskId);
}

class AddTaskCommentUseCase {
  const AddTaskCommentUseCase(this._repository);
  final TasksRepository _repository;
  Future<Either<Failure, TaskItem>> call({required String taskId, required TaskComment comment}) {
    return _repository.addComment(taskId: taskId, comment: comment);
  }
}
