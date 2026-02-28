import 'package:flutter/material.dart';
import 'package:flutter_technical_test/features/projects/domain/entities/project.dart';
import 'package:flutter_technical_test/shared/widgets/app_card.dart';

class ProjectTile extends StatelessWidget {
  const ProjectTile({
    required this.project,
    required this.isSelected,
    required this.onSelect,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  final Project project;
  final bool isSelected;
  final VoidCallback onSelect;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onSelect,
      borderRadius: BorderRadius.circular(14),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    project.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: isSelected ? Theme.of(context).colorScheme.primary : null,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
                IconButton(onPressed: onEdit, icon: const Icon(Icons.edit_outlined)),
                IconButton(onPressed: onDelete, icon: const Icon(Icons.delete_outline)),
              ],
            ),
            Text(project.description, maxLines: 2, overflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}
