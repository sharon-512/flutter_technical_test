import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_technical_test/core/utils/notification_service.dart';
import 'package:flutter_technical_test/features/tasks/domain/entities/task_item.dart';
import 'package:flutter_technical_test/features/tasks/domain/usecases/task_usecases.dart';
import 'package:uuid/uuid.dart';

part 'tasks_event.dart';
part 'tasks_state.dart';

class TasksBloc extends Bloc<TasksEvent, TasksState> {
  TasksBloc({
    required GetTasksUseCase getTasksUseCase,
    required UpsertTaskUseCase upsertTaskUseCase,
    required MoveTaskUseCase moveTaskUseCase,
    required DeleteTaskUseCase deleteTaskUseCase,
    required AddTaskCommentUseCase addTaskCommentUseCase,
    required LocalNotificationService notifications,
    required PushNotificationGateway pushGateway,
  })  : _getTasksUseCase = getTasksUseCase,
        _upsertTaskUseCase = upsertTaskUseCase,
        _moveTaskUseCase = moveTaskUseCase,
        _deleteTaskUseCase = deleteTaskUseCase,
        _addTaskCommentUseCase = addTaskCommentUseCase,
        _notifications = notifications,
        _pushGateway = pushGateway,
        super(const TasksState()) {
    on<TasksFetched>(_onFetched);
    on<TaskUpserted>(_onUpserted);
    on<TaskMoved>(_onMoved);
    on<TaskDeleted>(_onDeleted);
    on<TaskCommentAdded>(_onCommentAdded);
  }

  final GetTasksUseCase _getTasksUseCase;
  final UpsertTaskUseCase _upsertTaskUseCase;
  final MoveTaskUseCase _moveTaskUseCase;
  final DeleteTaskUseCase _deleteTaskUseCase;
  final AddTaskCommentUseCase _addTaskCommentUseCase;
  final LocalNotificationService _notifications;
  final PushNotificationGateway _pushGateway;

  Future<void> _onFetched(TasksFetched event, Emitter<TasksState> emit) async {
    emit(state.copyWith(status: TasksStatus.loading, projectId: event.projectId));
    final result = await _getTasksUseCase(event.projectId);
    result.fold(
      (failure) => emit(state.copyWith(status: TasksStatus.failure, errorMessage: failure.message)),
      (tasks) => emit(state.copyWith(status: TasksStatus.success, tasks: tasks, errorMessage: null)),
    );
  }

  Future<void> _onUpserted(TaskUpserted event, Emitter<TasksState> emit) async {
    final TaskItem normalized = event.task.id.isEmpty ? event.task.copyWith(id: const Uuid().v4()) : event.task;
    final result = await _upsertTaskUseCase(normalized);
    await result.fold(
      (failure) async {
        emit(state.copyWith(status: TasksStatus.failure, errorMessage: failure.message));
      },
      (task) async {
        await _notifications.notifyTaskUpdated(title: 'Task updated', body: task.title);
        await _pushGateway.sendTaskSignal(topic: 'project-${task.projectId}', payload: 'task_upserted');
        add(TasksFetched(task.projectId));
      },
    );
  }

  Future<void> _onMoved(TaskMoved event, Emitter<TasksState> emit) async {
    final result = await _moveTaskUseCase(taskId: event.taskId, status: event.status);
    await result.fold(
      (failure) async {
        emit(state.copyWith(status: TasksStatus.failure, errorMessage: failure.message));
      },
      (task) async {
        await _notifications.notifyTaskUpdated(
          title: 'Task moved',
          body: '${task.title} -> ${event.status.name}',
        );
        add(TasksFetched(task.projectId));
      },
    );
  }

  Future<void> _onDeleted(TaskDeleted event, Emitter<TasksState> emit) async {
    final result = await _deleteTaskUseCase(event.taskId);
    result.fold(
      (failure) => emit(state.copyWith(status: TasksStatus.failure, errorMessage: failure.message)),
      (_) {
        final String? projectId = state.projectId;
        if (projectId != null) {
          add(TasksFetched(projectId));
        }
      },
    );
  }

  Future<void> _onCommentAdded(TaskCommentAdded event, Emitter<TasksState> emit) async {
    final result = await _addTaskCommentUseCase(taskId: event.taskId, comment: event.comment);
    result.fold(
      (failure) => emit(state.copyWith(status: TasksStatus.failure, errorMessage: failure.message)),
      (task) => add(TasksFetched(task.projectId)),
    );
  }
}
