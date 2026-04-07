import 'package:event_tap/core/utils/colors.dart';
import 'package:event_tap/core/helper/navigator_helper.dart';
import 'package:event_tap/core/widgets/custom_snack_bars.dart';
import 'package:event_tap/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:event_tap/features/auth/presentation/bloc/auth/auth_event.dart';
import 'package:event_tap/features/auth/presentation/bloc/auth/auth_state.dart';
import 'package:event_tap/features/auth/presentation/pages/register_page.dart';
import 'package:event_tap/features/auth/presentation/widgets/auth_button.dart';
import 'package:event_tap/features/auth/presentation/widgets/auth_center_title.dart';
import 'package:event_tap/features/auth/presentation/widgets/auth_text_form_field.dart';
import 'package:event_tap/features/auth/presentation/widgets/sign_in_up_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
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
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    context.read<AuthBloc>().add(
          AuthLoginSubmitted(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: BlocConsumer<AuthBloc, AuthState>(
            listenWhen: (previous, current) =>
                current is AuthFailure ||
                (current is AuthAuthenticated && previous is AuthLoading),
            listener: (context, state) {
              if (state is AuthFailure) {
                failureSnackBar(context: context, message: state.message);
              }
              if (state is AuthAuthenticated) {
                successSnackBar(context: context, message: 'Login successful');
              }
            },
            builder: (context, state) {
              final isLoading = state is AuthLoading;
              return SingleChildScrollView(
                child: AbsorbPointer(
                  absorbing: isLoading,
                  child: Opacity(
                    opacity: isLoading ? 0.65 : 1,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset('assets/images/logo.png', height: 150),
                            AuthCenterTitle(title: 'Welcome to Event Tap'),
                            const SizedBox(height: 10),
                            Text(
                              'Sign in to continue',
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.deepPink,
                              ),
                            ),
                            const SizedBox(height: 20),
                            AuthTextFormField(
                              controller: _emailController,
                              labelText: 'Email Address',
                              prefixIcon: Icons.mail_outline_rounded,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Please enter your email';
                                }
                                if (!value.contains('@')) {
                                  return 'Enter a valid email';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 20),
                            AuthTextFormField(
                              controller: _passwordController,
                              labelText: 'Password',
                              prefixIcon: Icons.lock_outline_rounded,
                              obscureText: true,
                              textInputAction: TextInputAction.done,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your password';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 30),
                            AuthButton(title: 'Sign in', onTap: _submit),
                            const SizedBox(height: 10),
                            SignInUpTextButton(
                              firstText: 'Don`t have an account?',
                              secondText: 'Sign up',
                              onPressed: () => NavigatorHelper.push(
                                context,
                                const RegisterPage(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
