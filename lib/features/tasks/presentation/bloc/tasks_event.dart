part of 'tasks_bloc.dart';

sealed class TasksEvent extends Equatable {
  const TasksEvent();

  @override
  List<Object?> get props => <Object?>[];
}

class TasksFetched extends TasksEvent {
  const TasksFetched(this.projectId);
  final String projectId;

  @override
  List<Object?> get props => <Object?>[projectId];
}

class TaskUpserted extends TasksEvent {
  const TaskUpserted(this.task);
  final TaskItem task;

  @override
  List<Object?> get props => <Object?>[task];
}

class TaskMoved extends TasksEvent {
  const TaskMoved({required this.taskId, required this.status});
  final String taskId;
  final TaskStatus status;

  @override
  List<Object?> get props => <Object?>[taskId, status];
}

class TaskDeleted extends TasksEvent {
  const TaskDeleted(this.taskId);
  final String taskId;

  @override
  List<Object?> get props => <Object?>[taskId];
}

class TaskCommentAdded extends TasksEvent {
  const TaskCommentAdded({required this.taskId, required this.comment});
  final String taskId;
  final TaskComment comment;

  @override
  List<Object?> get props => <Object?>[taskId, comment];
}
