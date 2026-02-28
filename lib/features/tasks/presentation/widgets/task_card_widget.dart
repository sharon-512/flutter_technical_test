import 'package:flutter/material.dart';
import 'package:flutter_technical_test/core/utils/date_formatter.dart';
import 'package:flutter_technical_test/features/tasks/domain/entities/task_item.dart';

class TaskCardWidget extends StatelessWidget {
  const TaskCardWidget({required this.task, super.key});

  final TaskItem task;

  @override
  Widget build(BuildContext context) {
    final Color tone = switch (task.priority) {
      TaskPriority.low => Colors.blue,
      TaskPriority.medium => Colors.orange,
      TaskPriority.high => Colors.red,
    };

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(task.title, style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            Text(task.description, maxLines: 2, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 8),
            Row(
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: tone.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(task.priority.name, style: TextStyle(color: tone)),
                ),
                const Spacer(),
                Text(DateFormatter.yMMMd(task.dueDate)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
