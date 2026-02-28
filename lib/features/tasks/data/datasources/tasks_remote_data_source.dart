import 'package:flutter_technical_test/core/network/mock_api_service.dart';
import 'package:flutter_technical_test/features/tasks/data/models/task_model.dart';
import 'package:flutter_technical_test/features/tasks/domain/entities/task_item.dart';
import 'package:uuid/uuid.dart';

class TasksRemoteDataSource {
  TasksRemoteDataSource(this._api);

  final MockApiService _api;
  final List<TaskModel> _tasks = <TaskModel>[
    TaskModel(
      id: 't-1',
      projectId: 'p-1',
      title: 'Finalize architecture RFC',
      description: 'Align module boundaries and ownership for release train.',
      dueDate: DateTime.now().add(const Duration(days: 2)),
      priority: TaskPriority.high,
      status: TaskStatus.todo,
    ),
    TaskModel(
      id: 't-2',
      projectId: 'p-1',
      title: 'Implement board drag-drop',
      description: 'Add smooth card transitions and drop targets.',
      dueDate: DateTime.now().add(const Duration(days: 4)),
      priority: TaskPriority.medium,
      status: TaskStatus.inProgress,
    ),
    TaskModel(
      id: 't-3',
      projectId: 'p-2',
      title: 'Publish onboarding experiment',
      description: 'Deploy A/B variant and monitor conversion events.',
      dueDate: DateTime.now().add(const Duration(days: 1)),
      priority: TaskPriority.high,
      status: TaskStatus.done,
    ),
  ];

  Future<List<TaskModel>> getTasks(String projectId) {
    return _api.run(() async {
      return _tasks.where((TaskModel item) => item.projectId == projectId).toList();
    });
  }

  Future<TaskModel> upsertTask(TaskModel task) {
    return _api.run(() async {
      final int index = _tasks.indexWhere((TaskModel t) => t.id == task.id);
      if (index >= 0) {
        _tasks[index] = task;
        return task;
      }
      final TaskModel created = task.id.isEmpty
          ? TaskModel(
              id: const Uuid().v4(),
              projectId: task.projectId,
              title: task.title,
              description: task.description,
              dueDate: task.dueDate,
              priority: task.priority,
              status: task.status,
              comments: task.comments,
            )
          : task;
      _tasks.add(created);
      return created;
    });
  }

  Future<TaskModel> moveTask({required String taskId, required TaskStatus status}) {
    return _api.run(() async {
      final int index = _tasks.indexWhere((TaskModel task) => task.id == taskId);
      if (index < 0) {
        throw Exception('Task not found.');
      }
      final TaskModel updated = TaskModel.fromEntity(_tasks[index].copyWith(status: status));
      _tasks[index] = updated;
      return updated;
    });
  }

  Future<void> deleteTask(String taskId) {
    return _api.run(() async {
      _tasks.removeWhere((TaskModel task) => task.id == taskId);
    });
  }

  Future<TaskModel> addComment({required String taskId, required TaskComment comment}) {
    return _api.run(() async {
      final int index = _tasks.indexWhere((TaskModel task) => task.id == taskId);
      if (index < 0) {
        throw Exception('Task not found.');
      }
      final List<TaskComment> nextComments = List<TaskComment>.from(_tasks[index].comments)..add(comment);
      final TaskModel updated = TaskModel.fromEntity(_tasks[index].copyWith(comments: nextComments));
      _tasks[index] = updated;
      return updated;
    });
  }
}
