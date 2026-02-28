import 'package:flutter/material.dart';
import 'package:flutter_technical_test/features/projects/domain/entities/project.dart';
import 'package:flutter_technical_test/features/tasks/presentation/pages/task_board_page.dart';

class ProjectTasksPage extends StatelessWidget {
  const ProjectTasksPage({required this.project, super.key});

  final Project project;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(project.name),
      ),
      body: TaskBoardPage(projectId: project.id),
    );
  }
}
