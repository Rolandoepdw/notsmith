import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:notsmith/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:notsmith/shared/widgets/notsmith_logo.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        state.whenOrNull(authenticated: (_) => context.go('/'));
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0D0D0D),
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo
                  const NotsmithLogo(size: 120),
                  const SizedBox(height: 16),
                  const Text(
                    'Notsmith',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFF5F5F5),
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Forge your lessons',
                    style: TextStyle(fontSize: 16, color: Color(0xFF616161)),
                  ),
                  const SizedBox(height: 48),
                  // Google Sign-In button
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      final isLoading = state.maybeWhen(
                        loading: () => true,
                        orElse: () => false,
                      );
                      return SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: isLoading
                              ? null
                              : () => context
                                    .read<AuthCubit>()
                                    .signInWithGoogle(),
                          icon: isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.login),
                          label: Text(
                            isLoading
                                ? 'Connecting...'
                                : 'Continue with Google',
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE8754A),
                            foregroundColor: const Color(0xFF0D0D0D),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  // Skip button
                  TextButton(
                    onPressed: () => context.go('/'),
                    child: const Text(
                      'Continue without an account',
                      style: TextStyle(color: Color(0xFF616161)),
                    ),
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
