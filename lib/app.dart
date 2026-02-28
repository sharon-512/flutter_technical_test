import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_technical_test/core/di/injector.dart';
import 'package:flutter_technical_test/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_technical_test/features/auth/presentation/pages/login_page.dart';
import 'package:flutter_technical_test/features/projects/presentation/bloc/projects_bloc.dart';
import 'package:flutter_technical_test/features/projects/presentation/pages/projects_page.dart';
import 'package:flutter_technical_test/features/tasks/presentation/bloc/tasks_bloc.dart';
import 'package:flutter_technical_test/shared/themes/app_theme.dart';

void runCollabApp() {
  runApp(const CollaborationApp());
}

class CollaborationApp extends StatelessWidget {
  const CollaborationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<AuthBloc>(
          create: (_) => sl<AuthBloc>()..add(const AuthSessionChecked()),
        ),
        BlocProvider<ProjectsBloc>(create: (_) => sl<ProjectsBloc>()),
        BlocProvider<TasksBloc>(create: (_) => sl<TasksBloc>()),
      ],
      child: MaterialApp(
        title: 'Collab Board',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (BuildContext context, AuthState state) {
            if (state.status == AuthStatus.authenticated) {
              return const ProjectsPage();
            }
            return const LoginPage();
          },
        ),
      ),
    );
  }
}
