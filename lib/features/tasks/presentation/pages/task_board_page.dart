import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_technical_test/features/tasks/domain/entities/task_item.dart';
import 'package:flutter_technical_test/features/tasks/presentation/bloc/tasks_bloc.dart';
import 'package:flutter_technical_test/features/tasks/presentation/pages/task_detail_page.dart';
import 'package:flutter_technical_test/features/tasks/presentation/widgets/kanban_column.dart';

class TaskBoardPage extends StatefulWidget {
  const TaskBoardPage({required this.projectId, super.key});

  final String projectId;

  @override
  State<TaskBoardPage> createState() => _TaskBoardPageState();
}

class _TaskBoardPageState extends State<TaskBoardPage> {
  @override
  void initState() {
    super.initState();
    context.read<TasksBloc>().add(TasksFetched(widget.projectId));
  }

  @override
  void didUpdateWidget(covariant TaskBoardPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.projectId != widget.projectId) {
      context.read<TasksBloc>().add(TasksFetched(widget.projectId));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: BlocBuilder<TasksBloc, TasksState>(
        builder: (BuildContext context, TasksState state) {
          if (state.projectId != widget.projectId) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == TasksStatus.loading && state.tasks.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          final List<TaskItem> todo = state.tasks.where((TaskItem t) => t.status == TaskStatus.todo).toList();
          final List<TaskItem> inProgress = state.tasks.where((TaskItem t) => t.status == TaskStatus.inProgress).toList();
          final List<TaskItem> done = state.tasks.where((TaskItem t) => t.status == TaskStatus.done).toList();

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text('Task Board', style: Theme.of(context).textTheme.titleLarge),
                  const Spacer(),
                  FilledButton.icon(
                    onPressed: () => _openTaskDetail(context, projectId: widget.projectId),
                    icon: const Icon(Icons.add_task),
                    label: const Text('New Task'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    final bool compact = constraints.maxWidth < 900;
                    if (compact) {
                      return ListView(
                        children: <Widget>[
                          KanbanColumn(
                            title: 'To Do',
                            status: TaskStatus.todo,
                            items: todo,
                            onTaskTap: (TaskItem task) => _openTaskDetail(context, projectId: task.projectId, task: task),
                          ),
                          const SizedBox(height: 10),
                          KanbanColumn(
                            title: 'In Progress',
                            status: TaskStatus.inProgress,
                            items: inProgress,
                            onTaskTap: (TaskItem task) => _openTaskDetail(context, projectId: task.projectId, task: task),
                          ),
                          const SizedBox(height: 10),
                          KanbanColumn(
                            title: 'Done',
                            status: TaskStatus.done,
                            items: done,
                            onTaskTap: (TaskItem task) => _openTaskDetail(context, projectId: task.projectId, task: task),
                          ),
                        ],
                      );
                    }

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Expanded(
                          child: KanbanColumn(
                            title: 'To Do',
                            status: TaskStatus.todo,
                            items: todo,
                            onTaskTap: (TaskItem task) => _openTaskDetail(context, projectId: task.projectId, task: task),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: KanbanColumn(
                            title: 'In Progress',
                            status: TaskStatus.inProgress,
                            items: inProgress,
                            onTaskTap: (TaskItem task) => _openTaskDetail(context, projectId: task.projectId, task: task),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: KanbanColumn(
                            title: 'Done',
                            status: TaskStatus.done,
                            items: done,
                            onTaskTap: (TaskItem task) => _openTaskDetail(context, projectId: task.projectId, task: task),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _openTaskDetail(BuildContext context, {required String projectId, TaskItem? task}) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TaskDetailPage(projectId: projectId, task: task),
      ),
    );
  }
}
