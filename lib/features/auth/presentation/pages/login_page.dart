import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/utils/context_extensions.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../cubit/auth_form_state.dart';
import '../cubit/login_cubit.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_switch_prompt.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<LoginCubit>(),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    context.read<LoginCubit>().login(
          email: _emailController.text,
          password: _passwordController.text,
        );
  }

  void _forgotPassword() {
    final emailError = Validators.email(_emailController.text);
    if (emailError != null) {
      context.showSnack('Enter your email above to reset your password', isError: true);
      return;
    }
    context.read<LoginCubit>().resetPassword(_emailController.text);
  }

  void _onStateChanged(BuildContext context, AuthFormState state) {
    switch (state.status) {
      case AuthFormStatus.success:
        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.main, (_) => false);
      case AuthFormStatus.failure:
        context.showSnack(state.message ?? 'Login failed', isError: true);
      case AuthFormStatus.resetEmailSent:
        context.showSnack(state.message ?? 'Reset email sent');
      case AuthFormStatus.initial || AuthFormStatus.loading:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, AuthFormState>(
      listener: _onStateChanged,
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 40, 24, 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const AuthHeader(
                    title: 'Welcome back',
                    subtitle: 'Sign in to keep rating, reviewing and saving your favorite movies.',
                  ),
                  const SizedBox(height: 36),
                  AppTextField(
                    controller: _emailController,
                    hint: 'Email',
                    icon: Icons.mail_outline_rounded,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validator: Validators.email,
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _passwordController,
                    hint: 'Password',
                    icon: Icons.lock_outline_rounded,
                    isPassword: true,
                    textInputAction: TextInputAction.done,
                    validator: Validators.password,
                    onSubmitted: (_) => _submit(),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: _forgotPassword,
                      child: const Text('Forgot password?'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  BlocBuilder<LoginCubit, AuthFormState>(
                    builder: (context, state) => PrimaryButton(
                      label: 'Login',
                      isLoading: state.isLoading,
                      onPressed: _submit,
                    ),
                  ),
                  const SizedBox(height: 24),
                  AuthSwitchPrompt(
                    question: "Don't have an account?",
                    actionLabel: 'Register',
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.register),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
