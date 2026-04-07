import 'package:event_tap/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:event_tap/features/auth/presentation/bloc/auth/auth_state.dart';
import 'package:event_tap/features/auth/presentation/pages/login_page.dart';
import 'package:event_tap/main_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCheckPage extends StatelessWidget {
  const AuthCheckPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return switch (state) {
          AuthChecking() => const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            ),
          AuthAuthenticated() => const MainPage(),
          AuthUnauthenticated() ||
          AuthLoading() ||
          AuthFailure() =>
            const LoginPage(),
        };
      },
    );
  }
}
