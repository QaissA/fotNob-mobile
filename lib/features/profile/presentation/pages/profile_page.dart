import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/shared/widgets/empty_state.dart';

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
      body: const EmptyState(
        message: 'Sign in to view your profile',
        icon: Icons.person_outline,
      ),
    );
  }
}
