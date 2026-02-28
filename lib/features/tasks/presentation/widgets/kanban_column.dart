import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_technical_test/features/tasks/domain/entities/task_item.dart';
import 'package:flutter_technical_test/features/tasks/presentation/bloc/tasks_bloc.dart';
import 'package:flutter_technical_test/features/tasks/presentation/widgets/task_card_widget.dart';
import 'package:flutter_technical_test/shared/widgets/app_card.dart';

class KanbanColumn extends StatelessWidget {
  const KanbanColumn({
    required this.title,
    required this.status,
    required this.items,
    required this.onTaskTap,
    super.key,
  });

  final String title;
  final TaskStatus status;
  final List<TaskItem> items;
  final ValueChanged<TaskItem> onTaskTap;

  @override
  Widget build(BuildContext context) {
    return DragTarget<TaskItem>(
      onAcceptWithDetails: (DragTargetDetails<TaskItem> details) {
        context.read<TasksBloc>().add(TaskMoved(taskId: details.data.id, status: status));
      },
      builder: (BuildContext context, List<TaskItem?> candidateItems, List<dynamic> rejectedItems) {
        return AppCard(
          child: Column(
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  Chip(label: Text('${items.length}')),
                ],
              ),
              const SizedBox(height: 8),
              for (final TaskItem item in items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: LongPressDraggable<TaskItem>(
                    data: item,
                    feedback: Material(
                      elevation: 3,
                      child: SizedBox(width: 280, child: TaskCardWidget(task: item)),
                    ),
                    childWhenDragging: Opacity(
                      opacity: 0.4,
                      child: TaskCardWidget(task: item),
                    ),
                    child: InkWell(
                      onTap: () => onTaskTap(item),
                      child: TaskCardWidget(task: item),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
