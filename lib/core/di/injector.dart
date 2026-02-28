import 'package:get_it/get_it.dart';
import 'package:flutter_technical_test/core/network/mock_api_service.dart';
import 'package:flutter_technical_test/core/utils/notification_service.dart';
import 'package:flutter_technical_test/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_technical_test/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_technical_test/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_technical_test/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_technical_test/features/auth/domain/usecases/logout_usecase.dart';
import 'package:flutter_technical_test/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_technical_test/features/projects/data/datasources/projects_local_data_source.dart';
import 'package:flutter_technical_test/features/projects/data/datasources/projects_remote_data_source.dart';
import 'package:flutter_technical_test/features/projects/data/repositories/projects_repository_impl.dart';
import 'package:flutter_technical_test/features/projects/domain/repositories/projects_repository.dart';
import 'package:flutter_technical_test/features/projects/domain/usecases/project_usecases.dart';
import 'package:flutter_technical_test/features/projects/presentation/bloc/projects_bloc.dart';
import 'package:flutter_technical_test/features/tasks/data/datasources/tasks_local_data_source.dart';
import 'package:flutter_technical_test/features/tasks/data/datasources/tasks_remote_data_source.dart';
import 'package:flutter_technical_test/features/tasks/data/repositories/tasks_repository_impl.dart';
import 'package:flutter_technical_test/features/tasks/domain/repositories/tasks_repository.dart';
import 'package:flutter_technical_test/features/tasks/domain/usecases/task_usecases.dart';
import 'package:flutter_technical_test/features/tasks/presentation/bloc/tasks_bloc.dart';

final GetIt sl = GetIt.instance;

Future<void> configureDependencies() async {
  if (sl.isRegistered<MockApiService>()) {
    return;
  }

  sl.registerLazySingleton<MockApiService>(() => const MockApiService());

  sl.registerLazySingleton<LocalNotificationService>(() => MockLocalNotificationService());
  sl.registerLazySingleton<PushNotificationGateway>(() => MockPushNotificationGateway());

  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSource(sl()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(sl()));
  sl.registerLazySingleton<LogoutUseCase>(() => LogoutUseCase(sl()));
  sl.registerFactory<AuthBloc>(
    () => AuthBloc(loginUseCase: sl(), logoutUseCase: sl(), authRepository: sl()),
  );

  sl.registerLazySingleton<ProjectsRemoteDataSource>(() => ProjectsRemoteDataSource(sl()));
  sl.registerLazySingleton<ProjectsLocalDataSource>(ProjectsLocalDataSource.new);
  sl.registerLazySingleton<ProjectsRepository>(() => ProjectsRepositoryImpl(sl(), sl()));
  sl.registerLazySingleton<GetProjectsUseCase>(() => GetProjectsUseCase(sl()));
  sl.registerLazySingleton<CreateProjectUseCase>(() => CreateProjectUseCase(sl()));
  sl.registerLazySingleton<UpdateProjectUseCase>(() => UpdateProjectUseCase(sl()));
  sl.registerLazySingleton<DeleteProjectUseCase>(() => DeleteProjectUseCase(sl()));
  sl.registerFactory<ProjectsBloc>(
    () => ProjectsBloc(
      getProjectsUseCase: sl(),
      createProjectUseCase: sl(),
      updateProjectUseCase: sl(),
      deleteProjectUseCase: sl(),
    ),
  );

  sl.registerLazySingleton<TasksRemoteDataSource>(() => TasksRemoteDataSource(sl()));
  sl.registerLazySingleton<TasksLocalDataSource>(TasksLocalDataSource.new);
  sl.registerLazySingleton<TasksRepository>(() => TasksRepositoryImpl(sl(), sl()));
  sl.registerLazySingleton<GetTasksUseCase>(() => GetTasksUseCase(sl()));
  sl.registerLazySingleton<UpsertTaskUseCase>(() => UpsertTaskUseCase(sl()));
  sl.registerLazySingleton<MoveTaskUseCase>(() => MoveTaskUseCase(sl()));
  sl.registerLazySingleton<DeleteTaskUseCase>(() => DeleteTaskUseCase(sl()));
  sl.registerLazySingleton<AddTaskCommentUseCase>(() => AddTaskCommentUseCase(sl()));
  sl.registerFactory<TasksBloc>(
    () => TasksBloc(
      getTasksUseCase: sl(),
      upsertTaskUseCase: sl(),
      moveTaskUseCase: sl(),
      deleteTaskUseCase: sl(),
      addTaskCommentUseCase: sl(),
      notifications: sl(),
      pushGateway: sl(),
    ),
  );

  await sl<LocalNotificationService>().init();
  await sl<PushNotificationGateway>().registerDevice();
}
