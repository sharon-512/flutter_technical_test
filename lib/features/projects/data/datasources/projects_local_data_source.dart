import 'package:flutter_technical_test/features/projects/data/models/project_model.dart';

class ProjectsLocalDataSource {
  List<ProjectModel> _cache = <ProjectModel>[];

  Future<void> save(List<ProjectModel> projects) async {
    _cache = List<ProjectModel>.from(projects);
    // To use SharedPreferences/Hive: serialize and persist here.
  }

  Future<List<ProjectModel>> read() async {
    return List<ProjectModel>.from(_cache);
  }
}
