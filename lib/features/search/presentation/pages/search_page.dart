import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLow,
        foregroundColor: AppColors.onSurface,
        title: TextField(
          autofocus: true,
          style: AppTextStyles.bodyMd,
          decoration: const InputDecoration(
            hintText: 'Search players, teams, leagues…',
            hintStyle: TextStyle(color: AppColors.onSurfaceVariant),
            border: InputBorder.none,
          ),
        ),
      ),
      body: const Center(
        child: Text(
          'Search coming soon',
          style: TextStyle(color: AppColors.onSurfaceVariant),
        ),
      ),
    );
  }
}
