import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/core/di/injection_container.dart';
import 'package:fotmob_clone/core/router/route_names.dart';
import 'package:fotmob_clone/features/leagues/domain/entities/competition.dart';
import 'package:fotmob_clone/features/leagues/domain/usecases/get_competitions.dart';
import 'package:fotmob_clone/features/leagues/presentation/bloc/leagues_cubit.dart';
import 'package:fotmob_clone/features/leagues/presentation/bloc/leagues_state.dart';
import 'package:fotmob_clone/shared/widgets/empty_state.dart';
import 'package:fotmob_clone/shared/widgets/error_view.dart';
import 'package:fotmob_clone/shared/widgets/loading_skeleton.dart';
import 'package:go_router/go_router.dart';

class LeaguesPage extends StatelessWidget {
  const LeaguesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LeaguesCubit(sl<GetCompetitions>())..load(),
      child: const _LeaguesView(),
    );
  }
}

class _LeaguesView extends StatelessWidget {
  const _LeaguesView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLow,
        title: Text('LEAGUES', style: AppTextStyles.appTitle),
        automaticallyImplyLeading: false,
      ),
      body: BlocBuilder<LeaguesCubit, LeaguesState>(
        builder: (context, state) {
          return switch (state) {
            LeaguesInitial() || LeaguesLoading() =>
              const ScoresLoadingSkeleton(),
            LeaguesError(:final message) => ErrorView(
                message: message,
                onRetry: () => context.read<LeaguesCubit>().load(),
              ),
            LeaguesLoaded(:final competitions) when competitions.isEmpty =>
              const EmptyState(
                message: 'No leagues available.',
                icon: Icons.emoji_events_outlined,
              ),
            LeaguesLoaded(:final competitions) => ListView.separated(
                padding:
                    const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                itemCount: competitions.length,
                separatorBuilder: (_, __) => Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.outlineFaint,
                  indent: AppSpacing.pagePaddingH,
                  endIndent: AppSpacing.pagePaddingH,
                ),
                itemBuilder: (context, index) =>
                    _LeagueTile(competition: competitions[index]),
              ),
          };
        },
      ),
    );
  }
}

class _LeagueTile extends StatelessWidget {
  const _LeagueTile({required this.competition});

  final Competition competition;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.pushNamed(
        RouteNames.leagueDetail,
        pathParameters: {'code': competition.code},
        extra: <String, String?>{
          'name': competition.name,
          'logoUrl': competition.logoUrl,
        },
      ),
      splashColor: AppColors.primary.withValues(alpha: 0.08),
      highlightColor: AppColors.primary.withValues(alpha: 0.04),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.pagePaddingH,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            // Logo or code badge
            if (competition.logoUrl != null)
              SizedBox(
                width: 36,
                height: 36,
                child: Image.network(
                  competition.logoUrl!,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) =>
                      _CodeBadge(code: competition.code),
                ),
              )
            else
              _CodeBadge(code: competition.code),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(competition.name, style: AppTextStyles.bodyMd),
                  const SizedBox(height: 2),
                  Text(
                    competition.country,
                    style: AppTextStyles.bodySmMuted,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: AppColors.onSurfaceVariant,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

class _CodeBadge extends StatelessWidget {
  const _CodeBadge({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(6),
      ),
      alignment: Alignment.center,
      child: Text(
        code.length > 3 ? code.substring(0, 3) : code,
        style: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 9,
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
