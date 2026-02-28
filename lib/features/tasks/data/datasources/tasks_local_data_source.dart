import 'package:flutter_technical_test/features/tasks/data/models/task_model.dart';

class TasksLocalDataSource {
  final Map<String, List<TaskModel>> _cache = <String, List<TaskModel>>{};

  Future<void> save(String projectId, List<TaskModel> tasks) async {
    _cache[projectId] = List<TaskModel>.from(tasks);
    // To use Hive/SharedPreferences: persist serialized task list by project key.
  }

  Future<List<TaskModel>> read(String projectId) async {
    return List<TaskModel>.from(_cache[projectId] ?? <TaskModel>[]);
  }
}
