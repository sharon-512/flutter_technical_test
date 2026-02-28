import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_technical_test/core/utils/date_formatter.dart';
import 'package:flutter_technical_test/features/tasks/domain/entities/task_item.dart';
import 'package:flutter_technical_test/features/tasks/presentation/bloc/tasks_bloc.dart';
import 'package:flutter_technical_test/shared/widgets/app_text_field.dart';

class TaskDetailPage extends StatefulWidget {
  const TaskDetailPage({required this.projectId, super.key, this.task});

  final String projectId;
  final TaskItem? task;

  @override
  State<TaskDetailPage> createState() => _TaskDetailPageState();
}

class _TaskDetailPageState extends State<TaskDetailPage> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _dueDateController;
  late final TextEditingController _commentController;
  late TaskPriority _priority;
  late DateTime _dueDate;

  @override
  void initState() {
    super.initState();
    final TaskItem? task = widget.task;
    _titleController = TextEditingController(text: task?.title ?? '');
    _descriptionController = TextEditingController(text: task?.description ?? '');
    _dueDate = task?.dueDate ?? DateTime.now().add(const Duration(days: 3));
    _dueDateController = TextEditingController(text: DateFormatter.yMMMd(_dueDate));
    _priority = task?.priority ?? TaskPriority.medium;
    _commentController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _dueDateController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final TaskItem? task = widget.task;
    return Scaffold(
      appBar: AppBar(title: Text(task == null ? 'Create Task' : 'Task Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          AppTextField(controller: _titleController, label: 'Title'),
          const SizedBox(height: 10),
          AppTextField(controller: _descriptionController, label: 'Description', maxLines: 3),
          const SizedBox(height: 10),
          AppTextField(
            controller: _dueDateController,
            label: 'Due date',
            readOnly: true,
            onTap: _pickDate,
          ),
          const SizedBox(height: 10),
          SizedBox(
            child: DropdownButtonFormField<TaskPriority>(
              isExpanded: false,
              initialValue: _priority,
              items: TaskPriority.values
                  .map((TaskPriority p) => DropdownMenuItem<TaskPriority>(value: p, child: Text(p.name)))
                  .toList(),
              onChanged: (TaskPriority? value) {
                if (value != null) {
                  setState(() => _priority = value);
                }
              },
              decoration: const InputDecoration(labelText: 'Priority'),
            ),
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: _save,
            child: Text(task == null ? 'Create Task' : 'Update Task'),
          ),
          if (task != null) ...<Widget>[
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {
                context.read<TasksBloc>().add(TaskDeleted(task.id));
                Navigator.pop(context);
              },
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete Task'),
            ),
            const SizedBox(height: 18),
            Text('Comments', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            ...task.comments.map((TaskComment c) {
              return ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(c.message),
                subtitle: Text('${c.author} • ${DateFormatter.yMMMd(c.createdAt)}'),
              );
            }),
            Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: const InputDecoration(hintText: 'Add comment'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    final String text = _commentController.text.trim();
                    if (text.isEmpty) {
                      return;
                    }
                    context.read<TasksBloc>().add(
                          TaskCommentAdded(
                            taskId: task.id,
                            comment: TaskComment(
                              id: DateTime.now().millisecondsSinceEpoch.toString(),
                              author: 'You',
                              message: text,
                              createdAt: DateTime.now(),
                            ),
                          ),
                        );
                    _commentController.clear();
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      firstDate: DateTime.now().subtract(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      initialDate: _dueDate,
    );
    if (picked == null) {
      return;
    }
    setState(() {
      _dueDate = picked;
      _dueDateController.text = DateFormatter.yMMMd(picked);
    });
  }

  void _save() {
    final TaskItem next = TaskItem(
      id: widget.task?.id ?? '',
      projectId: widget.projectId,
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      dueDate: _dueDate,
      priority: _priority,
      status: widget.task?.status ?? TaskStatus.todo,
      comments: widget.task?.comments ?? const <TaskComment>[],
    );
    context.read<TasksBloc>().add(TaskUpserted(next));
    Navigator.pop(context);
  }
}
