import 'package:flutter_technical_test/features/projects/domain/entities/project.dart';

class ProjectModel extends Project {
  const ProjectModel({required super.id, required super.name, required super.description});

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
    );
  }

  factory ProjectModel.fromEntity(Project project) {
    return ProjectModel(id: project.id, name: project.name, description: project.description);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'id': id, 'name': name, 'description': description};
  }
}
