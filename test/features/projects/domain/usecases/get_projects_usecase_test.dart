import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_technical_test/core/error/failures.dart';
import 'package:flutter_technical_test/features/projects/domain/entities/project.dart';
import 'package:flutter_technical_test/features/projects/domain/repositories/projects_repository.dart';
import 'package:flutter_technical_test/features/projects/domain/usecases/project_usecases.dart';
import 'package:mocktail/mocktail.dart';

class MockProjectsRepository extends Mock implements ProjectsRepository {}

void main() {
  late MockProjectsRepository repository;
  late GetProjectsUseCase useCase;

  setUp(() {
    repository = MockProjectsRepository();
    useCase = GetProjectsUseCase(repository);
  });

  test('returns project list when repository succeeds', () async {
    final List<Project> expected = <Project>[
      const Project(id: '1', name: 'Platform', description: 'desc'),
    ];

    when(() => repository.getProjects()).thenAnswer((_) async => Right<Failure, List<Project>>(expected));

    final result = await useCase();

    expect(result, Right<Failure, List<Project>>(expected));
    verify(() => repository.getProjects()).called(1);
  });
}
