import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/shared/widgets/empty_state.dart';

class TeamPage extends StatelessWidget {
  const TeamPage({required this.teamId, super.key});

  final String teamId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLow,
        foregroundColor: AppColors.onSurface,
        title: const Text('Team'),
      ),
      body: const EmptyState(
        message: 'Team profile coming soon',
        icon: Icons.shield_outlined,
      ),
    );
  }
}
