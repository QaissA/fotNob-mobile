import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/shared/widgets/empty_state.dart';

class PlayerPage extends StatelessWidget {
  const PlayerPage({required this.playerId, super.key});

  final String playerId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLow,
        foregroundColor: AppColors.onSurface,
        title: const Text('Player'),
      ),
      body: const EmptyState(
        message: 'Player profile coming soon',
        icon: Icons.person_outline,
      ),
    );
  }
}
