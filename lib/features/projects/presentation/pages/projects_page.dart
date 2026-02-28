import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_technical_test/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_technical_test/features/projects/domain/entities/project.dart';
import 'package:flutter_technical_test/features/projects/presentation/bloc/projects_bloc.dart';
import 'package:flutter_technical_test/features/projects/presentation/pages/project_tasks_page.dart';
import 'package:flutter_technical_test/features/projects/presentation/pages/projects_dashboard_page.dart';

class ProjectsPage extends StatefulWidget {
  const ProjectsPage({super.key});

  @override
  State<ProjectsPage> createState() => _ProjectsPageState();
}

class _ProjectsPageState extends State<ProjectsPage> {
  @override
  void initState() {
    super.initState();
    context.read<ProjectsBloc>().add(const ProjectsFetched());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Projects'),
        actions: <Widget>[
          TextButton.icon(
            onPressed: () => context.read<AuthBloc>().add(const AuthLogoutRequested()),
            icon: const Icon(Icons.logout),
            label: const Text('Sign Out'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ProjectsDashboardPage(
        onProjectTap: (Project project) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => ProjectTasksPage(project: project),
            ),
          );
        },
      ),
    );
  }
}
