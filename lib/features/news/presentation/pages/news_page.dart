import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/core/di/injection_container.dart';
import 'package:fotmob_clone/features/news/domain/entities/article.dart';
import 'package:fotmob_clone/features/news/domain/usecases/get_article_by_id.dart';
import 'package:fotmob_clone/features/news/domain/usecases/get_news.dart';
import 'package:fotmob_clone/features/news/presentation/bloc/news_cubit.dart';
import 'package:fotmob_clone/features/news/presentation/bloc/news_state.dart';
import 'package:fotmob_clone/shared/widgets/empty_state.dart';
import 'package:fotmob_clone/shared/widgets/error_view.dart';
import 'package:fotmob_clone/shared/widgets/loading_skeleton.dart';
import 'package:go_router/go_router.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({this.articleId, super.key});

  final String? articleId;

  @override
  Widget build(BuildContext context) {
    if (articleId != null) {
      return BlocProvider(
        create: (_) =>
            ArticleCubit(sl<GetArticleById>())..load(articleId!),
        child: _ArticleDetailView(articleId: articleId!),
      );
    }
    return BlocProvider(
      create: (_) => NewsCubit(sl<GetNews>())..load(),
      child: const _NewsListView(),
    );
  }
}

// ── News list ─────────────────────────────────────────────────────────────────

class _NewsListView extends StatelessWidget {
  const _NewsListView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLow,
        title: Text('NEWS', style: AppTextStyles.appTitle),
        automaticallyImplyLeading: false,
      ),
      body: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          return switch (state) {
            NewsInitial() || NewsLoading() => const ScoresLoadingSkeleton(),
            NewsError(:final message) => ErrorView(
                message: message,
                onRetry: () => context.read<NewsCubit>().load(),
              ),
            NewsLoaded(:final articles) when articles.isEmpty =>
              const EmptyState(
                message: 'No news articles available.',
                icon: Icons.article_outlined,
              ),
            NewsLoaded(:final articles) => ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                itemCount: articles.length,
                separatorBuilder: (_, __) => Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.outlineFaint,
                  indent: AppSpacing.pagePaddingH,
                  endIndent: AppSpacing.pagePaddingH,
                ),
                itemBuilder: (context, index) =>
                    _ArticleTile(article: articles[index]),
              ),
          };
        },
      ),
    );
  }
}

class _ArticleTile extends StatelessWidget {
  const _ArticleTile({required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.pushNamed(
        'article',
        pathParameters: {'id': article.id},
      ),
      splashColor: AppColors.primary.withValues(alpha: 0.08),
      highlightColor: AppColors.primary.withValues(alpha: 0.04),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.pagePaddingH,
          vertical: AppSpacing.md,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(article.title, style: AppTextStyles.bodyMd),
                  if (article.summary != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      article.summary!,
                      style: AppTextStyles.bodySmMuted,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const SizedBox(height: 4),
                  Text(
                    _formatDate(article.publishedAt),
                    style: AppTextStyles.bodySmMuted,
                  ),
                ],
              ),
            ),
            if (article.imageUrl != null) ...[
              const SizedBox(width: AppSpacing.md),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.network(
                  article.imageUrl!,
                  width: 72,
                  height: 72,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox(
                    width: 72,
                    height: 72,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDate(String iso) {
    try {
      final dt = DateTime.parse(iso).toLocal();
      return '${dt.day}/${dt.month}/${dt.year}';
    } catch (_) {
      return iso;
    }
  }
}

// ── Article detail ────────────────────────────────────────────────────────────

class _ArticleDetailView extends StatelessWidget {
  const _ArticleDetailView({required this.articleId});

  final String articleId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ArticleCubit, ArticleState>(
      builder: (context, state) {
        return switch (state) {
          ArticleInitial() || ArticleLoading() => Scaffold(
              backgroundColor: AppColors.background,
              appBar: AppBar(
                backgroundColor: AppColors.surfaceContainerLow,
                foregroundColor: AppColors.onSurface,
                title: const Text('Article'),
              ),
              body: const ScoresLoadingSkeleton(),
            ),
          ArticleError(:final message) => Scaffold(
              backgroundColor: AppColors.background,
              appBar: AppBar(
                backgroundColor: AppColors.surfaceContainerLow,
                foregroundColor: AppColors.onSurface,
                title: const Text('Article'),
              ),
              body: ErrorView(
                message: message,
                onRetry: () =>
                    context.read<ArticleCubit>().load(articleId),
              ),
            ),
          ArticleLoaded(:final article) => _ArticleDetailLoaded(
              article: article,
            ),
        };
      },
    );
  }
}

class _ArticleDetailLoaded extends StatelessWidget {
  const _ArticleDetailLoaded({required this.article});

  final Article article;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLow,
        foregroundColor: AppColors.onSurface,
        title: Text('News', style: AppTextStyles.appTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.pagePaddingH),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (article.imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  article.imageUrl!,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                ),
              ),
            const SizedBox(height: AppSpacing.md),
            Text(article.title, style: AppTextStyles.appTitle),
            const SizedBox(height: AppSpacing.sm),
            Text(
              _formatDate(article.publishedAt),
              style: AppTextStyles.bodySmMuted,
            ),
            if (article.source != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(article.source!, style: AppTextStyles.bodySmMuted),
            ],
            const SizedBox(height: AppSpacing.md),
            if (article.body != null)
              Text(article.body!, style: AppTextStyles.bodyMd)
            else if (article.summary != null)
              Text(article.summary!, style: AppTextStyles.bodyMd),
            if (article.url != null) ...[
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Full article: ${article.url}',
                style: AppTextStyles.bodySmMuted,
              ),
            ],
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    );
  }

  String _formatDate(String iso) {
    try {
      final dt = DateTime.parse(iso).toLocal();
      return '${dt.day}/${dt.month}/${dt.year}';
    } catch (_) {
      return iso;
    }
  }
}
