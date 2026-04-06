import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/features/auth/domain/entities/user.dart';
import 'package:fotmob_clone/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:fotmob_clone/features/auth/presentation/bloc/auth_event.dart';
import 'package:fotmob_clone/features/auth/presentation/bloc/auth_state.dart';
import 'package:fotmob_clone/shared/widgets/empty_state.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLow,
        title: Text('Profile', style: AppTextStyles.appTitle),
        automaticallyImplyLeading: false,
      ),
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state is AuthAuthenticated) {
            return _AuthenticatedBody(user: state.user);
          }
          return _UnauthenticatedBody();
        },
      ),
    );
  }
}

class _AuthenticatedBody extends StatelessWidget {
  const _AuthenticatedBody({required this.user});

  final User user;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          Center(
            child: CircleAvatar(
              radius: 40,
              backgroundColor: AppColors.surfaceContainerLowest,
              child: const Icon(
                Icons.person,
                size: 40,
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (user.displayName != null)
            Center(
              child: Text(
                user.displayName!,
                style: AppTextStyles.appTitle,
              ),
            ),
          Center(
            child: Text(
              user.email,
              style: AppTextStyles.bodyMd.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () =>
                context.read<AuthBloc>().add(const AuthLogoutRequested()),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.surfaceContainerLowest,
              foregroundColor: AppColors.onSurface,
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Sign Out'),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _UnauthenticatedBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const EmptyState(
          message: 'Sign in to view your profile',
          icon: Icons.person_outline,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 48),
          child: ElevatedButton(
            onPressed: () => context.push('/login'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.onPrimary,
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Sign In'),
          ),
        ),
        const SizedBox(height: 48),
      ],
    );
  }
}
