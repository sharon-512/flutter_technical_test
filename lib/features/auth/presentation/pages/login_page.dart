import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_technical_test/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_technical_test/shared/widgets/app_button.dart';
import 'package:flutter_technical_test/shared/widgets/app_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController(text: 'architect@saas.dev');
  final TextEditingController _passwordController = TextEditingController(text: 'Password@123');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: BlocBuilder<AuthBloc, AuthState>(
            builder: (BuildContext context, AuthState state) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Center(child: Text('Task Collaboration', style: Theme.of(context).textTheme.headlineMedium)),
                  const SizedBox(height: 6),
                  Center(child: Text('Sign in to manage projects and tasks', style: Theme.of(context).textTheme.bodyMedium)),
                  const SizedBox(height: 80),
                  AppTextField(controller: _emailController, label: 'Email'),
                  const SizedBox(height: 12),
                  AppTextField(controller: _passwordController, label: 'Password'),
                  const SizedBox(height: 12),
                  if (state.errorMessage != null)
                    Text(state.errorMessage!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                  const SizedBox(height: 12),
                  AppButton(
                    label: 'Sign In',
                    isBusy: state.status == AuthStatus.authenticating,
                    onPressed: () {
                      context.read<AuthBloc>().add(
                            AuthLoginRequested(
                              email: _emailController.text.trim(),
                              password: _passwordController.text.trim(),
                            ),
                          );
                    },
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
