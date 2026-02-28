part of 'tasks_bloc.dart';

enum TasksStatus { initial, loading, success, failure }

class TasksState extends Equatable {
  const TasksState({
    this.status = TasksStatus.initial,
    this.projectId,
    this.tasks = const <TaskItem>[],
    this.errorMessage,
  });

  final TasksStatus status;
  final String? projectId;
  final List<TaskItem> tasks;
  final String? errorMessage;

  TasksState copyWith({
    TasksStatus? status,
    String? projectId,
    List<TaskItem>? tasks,
    String? errorMessage,
  }) {
    return TasksState(
      status: status ?? this.status,
      projectId: projectId ?? this.projectId,
      tasks: tasks ?? this.tasks,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, projectId, tasks, errorMessage];
}
