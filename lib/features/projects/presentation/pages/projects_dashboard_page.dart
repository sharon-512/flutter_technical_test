import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_technical_test/features/projects/domain/entities/project.dart';
import 'package:flutter_technical_test/features/projects/presentation/bloc/projects_bloc.dart';
import 'package:flutter_technical_test/features/projects/presentation/widgets/project_tile.dart';
import 'package:flutter_technical_test/shared/widgets/app_button.dart';
import 'package:flutter_technical_test/shared/widgets/app_card.dart';

class ProjectsDashboardPage extends StatelessWidget {
  const ProjectsDashboardPage({required this.onProjectTap, super.key});

  final ValueChanged<Project> onProjectTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text('Projects', style: Theme.of(context).textTheme.titleLarge),
              AppButton(
                label: 'New',
                icon: Icons.add,
                onPressed: () => _showProjectDialog(context),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: BlocBuilder<ProjectsBloc, ProjectsState>(
              builder: (BuildContext context, ProjectsState state) {
                if (state.status == ProjectsStatus.loading && state.projects.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state.projects.isEmpty) {
                  return const AppCard(child: Text('No projects yet. Create your first project.'));
                }

                return AnimatedSwitcher(
                  duration: const Duration(milliseconds: 260),
                  child: ListView.separated(
                    key: ValueKey<int>(state.projects.length),
                    itemBuilder: (BuildContext itemContext, int index) {
                      final Project project = state.projects[index];
                      return ProjectTile(
                        project: project,
                        isSelected: state.selectedProjectId == project.id,
                        onSelect: () {
                          itemContext.read<ProjectsBloc>().add(ProjectSelected(project.id));
                          onProjectTap(project);
                        },
                        onEdit: () => _showProjectDialog(itemContext, existing: project),
                        onDelete: () => itemContext.read<ProjectsBloc>().add(ProjectDeleted(project.id)),
                      );
                    },
                    separatorBuilder: (BuildContext separatorContext, int separatorIndex) => const SizedBox(height: 8),
                    itemCount: state.projects.length,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showProjectDialog(BuildContext context, {Project? existing}) async {
    final TextEditingController nameController = TextEditingController(text: existing?.name ?? '');
    final TextEditingController descriptionController = TextEditingController(text: existing?.description ?? '');

    await showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(existing == null ? 'Create project' : 'Edit project'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
              const SizedBox(height: 8),
              TextField(
                controller: descriptionController,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
            FilledButton(
              onPressed: () {
                if (existing == null) {
                  context.read<ProjectsBloc>().add(
                        ProjectCreated(
                          name: nameController.text.trim(),
                          description: descriptionController.text.trim(),
                        ),
                      );
                } else {
                  context.read<ProjectsBloc>().add(
                        ProjectUpdated(
                          existing.copyWith(
                            name: nameController.text.trim(),
                            description: descriptionController.text.trim(),
                          ),
                        ),
                      );
                }
                Navigator.pop(dialogContext);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
