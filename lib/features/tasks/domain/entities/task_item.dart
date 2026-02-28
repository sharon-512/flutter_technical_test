import 'package:equatable/equatable.dart';

enum TaskStatus { todo, inProgress, done }
enum TaskPriority { low, medium, high }

class TaskComment extends Equatable {
  const TaskComment({required this.id, required this.author, required this.message, required this.createdAt});

  final String id;
  final String author;
  final String message;
  final DateTime createdAt;

  @override
  List<Object?> get props => <Object?>[id, author, message, createdAt];
}

class TaskItem extends Equatable {
  const TaskItem({
    required this.id,
    required this.projectId,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.priority,
    required this.status,
    this.comments = const <TaskComment>[],
  });

  final String id;
  final String projectId;
  final String title;
  final String description;
  final DateTime dueDate;
  final TaskPriority priority;
  final TaskStatus status;
  final List<TaskComment> comments;

  TaskItem copyWith({
    String? id,
    String? projectId,
    String? title,
    String? description,
    DateTime? dueDate,
    TaskPriority? priority,
    TaskStatus? status,
    List<TaskComment>? comments,
  }) {
    return TaskItem(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      comments: comments ?? this.comments,
    );
  }

  @override
  List<Object?> get props => <Object?>[id, projectId, title, description, dueDate, priority, status, comments];
}
