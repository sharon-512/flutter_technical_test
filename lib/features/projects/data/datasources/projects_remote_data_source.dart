import 'package:flutter_technical_test/core/network/mock_api_service.dart';
import 'package:flutter_technical_test/features/projects/data/models/project_model.dart';
import 'package:uuid/uuid.dart';

class ProjectsRemoteDataSource {
  ProjectsRemoteDataSource(this._api);

  final MockApiService _api;
  final List<ProjectModel> _items = <ProjectModel>[
    const ProjectModel(id: 'p-1', name: 'Mobile Platform', description: 'Core app roadmap and delivery.'),
    const ProjectModel(id: 'p-2', name: 'Growth Experiments', description: 'Acquisition and onboarding tasks.'),
  ];

  Future<List<ProjectModel>> getProjects() {
    return _api.run(() async => List<ProjectModel>.from(_items));
  }

  Future<ProjectModel> createProject({required String name, required String description}) {
    return _api.run(() async {
      final ProjectModel model = ProjectModel(id: const Uuid().v4(), name: name, description: description);
      _items.add(model);
      return model;
    });
  }

  Future<ProjectModel> updateProject(ProjectModel project) {
    return _api.run(() async {
      final int index = _items.indexWhere((ProjectModel item) => item.id == project.id);
      if (index < 0) {
        throw Exception('Project not found.');
      }
      _items[index] = project;
      return project;
    });
  }

  Future<void> deleteProject(String id) {
    return _api.run(() async {
      _items.removeWhere((ProjectModel item) => item.id == id);
    });
  }
}
