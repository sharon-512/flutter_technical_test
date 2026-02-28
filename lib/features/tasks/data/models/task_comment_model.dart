import 'package:flutter_technical_test/features/tasks/domain/entities/task_item.dart';

class TaskCommentModel extends TaskComment {
  const TaskCommentModel({required super.id, required super.author, required super.message, required super.createdAt});

  factory TaskCommentModel.fromJson(Map<String, dynamic> json) {
    return TaskCommentModel(
      id: json['id'] as String,
      author: json['author'] as String,
      message: json['message'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  factory TaskCommentModel.fromEntity(TaskComment comment) {
    return TaskCommentModel(
      id: comment.id,
      author: comment.author,
      message: comment.message,
      createdAt: comment.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'author': author,
      'message': message,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
