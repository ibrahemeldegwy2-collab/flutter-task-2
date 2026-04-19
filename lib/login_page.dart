import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ibarahim_task/cubit/login_cubit.dart';
import 'package:ibarahim_task/cubit/login_state.dart';


class LoginFormPage extends StatelessWidget {
  const LoginFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Form Validation')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) {
              return Column(
                children: [
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Email',
                      errorText: state.emailError,
                    ),
                    onChanged: (value) =>
                        context.read<LoginCubit>().onEmailChanged(value),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      errorText: state.passwordError,
                    ),
                    onChanged: (value) =>
                        context.read<LoginCubit>().onPasswordChanged(value),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: state.isValid ? () {} : null,
                    child: const Text('Login'),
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
