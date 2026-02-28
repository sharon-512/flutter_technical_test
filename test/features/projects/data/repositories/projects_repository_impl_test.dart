import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_technical_test/features/projects/data/datasources/projects_local_data_source.dart';
import 'package:flutter_technical_test/features/projects/data/datasources/projects_remote_data_source.dart';
import 'package:flutter_technical_test/features/projects/data/models/project_model.dart';
import 'package:flutter_technical_test/features/projects/data/repositories/projects_repository_impl.dart';
import 'package:flutter_technical_test/features/projects/domain/entities/project.dart';
import 'package:mocktail/mocktail.dart';

class MockRemote extends Mock implements ProjectsRemoteDataSource {}
class MockLocal extends Mock implements ProjectsLocalDataSource {}

void main() {
  late ProjectsRepositoryImpl repository;
  late MockRemote remote;
  late MockLocal local;

  setUp(() {
    remote = MockRemote();
    local = MockLocal();
    repository = ProjectsRepositoryImpl(remote, local);
  });

  test('returns remote data and caches it', () async {
    final List<ProjectModel> remoteItems = <ProjectModel>[
      const ProjectModel(id: 'p1', name: 'Alpha', description: 'desc'),
    ];

    when(() => remote.getProjects()).thenAnswer((_) async => remoteItems);
    when(() => local.save(any())).thenAnswer((_) async {});

    final result = await repository.getProjects();

    expect(result.isRight(), true);
    expect(result.getOrElse(() => <Project>[]).length, 1);
    verify(() => remote.getProjects()).called(1);
    verify(() => local.save(remoteItems)).called(1);
  });

  test('falls back to cache when remote fails', () async {
    when(() => remote.getProjects()).thenThrow(Exception('offline'));
    when(() => local.read()).thenAnswer(
      (_) async => <ProjectModel>[const ProjectModel(id: 'cached', name: 'Offline', description: 'cached')],
    );

    final result = await repository.getProjects();

    expect(result.isRight(), true);
    expect(result.getOrElse(() => <Project>[]).first.id, 'cached');
    verify(() => local.read()).called(1);
  });
}
