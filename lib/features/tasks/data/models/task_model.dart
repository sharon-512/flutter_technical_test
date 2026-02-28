import 'package:flutter_technical_test/features/tasks/data/models/task_comment_model.dart';
import 'package:flutter_technical_test/features/tasks/domain/entities/task_item.dart';

class TaskModel extends TaskItem {
  const TaskModel({
    required super.id,
    required super.projectId,
    required super.title,
    required super.description,
    required super.dueDate,
    required super.priority,
    required super.status,
    super.comments,
  });

  factory TaskModel.fromEntity(TaskItem task) {
    return TaskModel(
      id: task.id,
      projectId: task.projectId,
      title: task.title,
      description: task.description,
      dueDate: task.dueDate,
      priority: task.priority,
      status: task.status,
      comments: task.comments,
    );
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as String,
      projectId: json['projectId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      dueDate: DateTime.parse(json['dueDate'] as String),
      priority: TaskPriority.values.byName(json['priority'] as String),
      status: TaskStatus.values.byName(json['status'] as String),
      comments: (json['comments'] as List<dynamic>)
          .map((dynamic e) => TaskCommentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'projectId': projectId,
      'title': title,
      'description': description,
      'dueDate': dueDate.toIso8601String(),
      'priority': priority.name,
      'status': status.name,
      'comments': comments.map((TaskComment c) => TaskCommentModel.fromEntity(c).toJson()).toList(),
    };
  }
}
