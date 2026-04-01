import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/shared/widgets/empty_state.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({this.articleId, super.key});

  final String? articleId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLow,
        title: Text('News', style: AppTextStyles.appTitle),
        automaticallyImplyLeading: articleId != null,
      ),
      body: const EmptyState(
        message: 'News feed coming soon',
        icon: Icons.article_outlined,
      ),
    );
  }
}
