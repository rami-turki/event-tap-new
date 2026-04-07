import 'package:event_tap/core/utils/colors.dart';
import 'package:event_tap/core/helper/navigator_helper.dart';
import 'package:event_tap/core/utils/date_picker_helper.dart';
import 'package:event_tap/core/widgets/custom_snack_bars.dart';
import 'package:event_tap/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:event_tap/features/auth/presentation/bloc/auth/auth_event.dart';
import 'package:event_tap/features/auth/presentation/bloc/auth/auth_state.dart';
import 'package:event_tap/features/auth/presentation/widgets/auth_button.dart';
import 'package:event_tap/features/auth/presentation/widgets/auth_center_title.dart';
import 'package:event_tap/features/auth/presentation/widgets/auth_text_form_field.dart';
import 'package:event_tap/features/auth/presentation/widgets/sign_in_up_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _birthDateController = TextEditingController();

  int _sex = 0;
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _birthDateController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    context.read<AuthBloc>().add(
      AuthRegisterSubmitted(
        fullName: _fullNameController.text.trim(),
        password: _passwordController.text,
        cpassword: _confirmPasswordController.text,
        birthDate: _birthDateController.text.trim(),
        email: _emailController.text.trim(),
        sex: _sex,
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
                successSnackBar(
                  context: context,
                  message: 'Account created successfully',
                );
                Navigator.of(context).popUntil((route) => route.isFirst);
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
                              const SizedBox(height: 20),
                              Image.asset(
                                'assets/images/logo.png',
                                height: 120,
                              ),
                              AuthCenterTitle(title: 'Create Account'),
                              const SizedBox(height: 10),
                              Text(
                                'Sign up to get started',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: AppColors.deepPink,
                                ),
                              ),
                              const SizedBox(height: 25),
                              AuthTextFormField(
                                controller: _fullNameController,
                                labelText: 'Full Name',
                                prefixIcon: Icons.person_outline_rounded,
                                keyboardType: TextInputType.name,
                                textInputAction: TextInputAction.next,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Please enter your name';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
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
                              const SizedBox(height: 16),
                              AuthTextFormField(
                                controller: _passwordController,
                                labelText: 'Password',
                                prefixIcon: Icons.lock_outline_rounded,
                                obscureText: _obscurePassword,
                                textInputAction: TextInputAction.next,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: AppColors.deepPink,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter a password';
                                  }
                                  if (value.length < 6) {
                                    return 'At least 6 characters';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              AuthTextFormField(
                                controller: _confirmPasswordController,
                                labelText: 'Confirm Password',
                                prefixIcon: Icons.lock_outline_rounded,
                                obscureText: _obscureConfirm,
                                textInputAction: TextInputAction.next,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscureConfirm
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: AppColors.deepPink,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      _obscureConfirm = !_obscureConfirm;
                                    });
                                  },
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please confirm your password';
                                  }
                                  if (value != _passwordController.text) {
                                    return 'Passwords do not match';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              AuthTextFormField(
                                controller: _birthDateController,
                                labelText: 'Birth Date',
                                prefixIcon: Icons.cake_outlined,
                                readOnly: true,
                                onTap: isLoading
                                    ? null
                                    : () async {
                                        await DatePickerHelper.pickBirthDateToController(
                                          context: context,
                                          controller: _birthDateController,
                                        );
                                        if (mounted) {
                                          setState(() {});
                                        }
                                      },
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    Icons.calendar_month_rounded,
                                    color: AppColors.deepPink,
                                  ),
                                  onPressed: isLoading
                                      ? null
                                      : () async {
                                          await DatePickerHelper.pickBirthDateToController(
                                            context: context,
                                            controller: _birthDateController,
                                          );
                                          if (mounted) {
                                            setState(() {});
                                          }
                                        },
                                ),
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Please select your birth date';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 20),
                              Text(
                                'Gender',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.deepPink,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _buildGenderOption(
                                    icon: Icons.male_rounded,
                                    label: 'Male',
                                    value: 0,
                                    isSelected: _sex == 0,
                                    onTap: isLoading
                                        ? null
                                        : () => setState(() => _sex = 0),
                                  ),
                                  const SizedBox(width: 20),
                                  _buildGenderOption(
                                    icon: Icons.female_rounded,
                                    label: 'Female',
                                    value: 1,
                                    isSelected: _sex == 1,
                                    onTap: isLoading
                                        ? null
                                        : () => setState(() => _sex = 1),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 30),
                              AuthButton(
                                title: 'Create Account',
                                isLoading: isLoading,
                                onTap: _submit,
                              ),
                              const SizedBox(height: 10),
                              SignInUpTextButton(
                                firstText: 'Already have an account?',
                                secondText: 'Sign in',
                                onPressed: () => NavigatorHelper.pop(context),
                              ),
                              const SizedBox(height: 20),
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

  Widget _buildGenderOption({
    required IconData icon,
    required String label,
    required int value,
    required bool isSelected,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.deepPink : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.deepPink, width: 2),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : AppColors.deepPink,
              size: 22,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : AppColors.deepPink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
