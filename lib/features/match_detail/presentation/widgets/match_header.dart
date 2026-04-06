import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/core/router/route_names.dart';
import 'package:fotmob_clone/core/utils/match_utils.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';
import 'package:fotmob_clone/shared/widgets/live_pulse_badge.dart';
import 'package:fotmob_clone/shared/widgets/team_logo.dart';
import 'package:go_router/go_router.dart';

class MatchHeader extends StatelessWidget {
  const MatchHeader({required this.match, super.key});

  final Match match;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pagePaddingH,
        vertical: AppSpacing.xl,
      ),
      color: AppColors.surfaceContainerLow,
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => context.pushNamed(
                RouteNames.team,
                pathParameters: {'id': match.homeTeam.id},
              ),
              child: Column(
                children: [
                  TeamLogo(logoUrl: match.homeTeam.logoUrl, size: 48),
                  const SizedBox(height: 8),
                  Text(
                    match.homeTeam.name,
                    style: AppTextStyles.teamName,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
          _ScoreCenter(match: match),
          Expanded(
            child: GestureDetector(
              onTap: () => context.pushNamed(
                RouteNames.team,
                pathParameters: {'id': match.awayTeam.id},
              ),
              child: Column(
                children: [
                  TeamLogo(logoUrl: match.awayTeam.logoUrl, size: 48),
                  const SizedBox(height: 8),
                  Text(
                    match.awayTeam.name,
                    style: AppTextStyles.teamName,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreCenter extends StatelessWidget {
  const _ScoreCenter({required this.match});

  final Match match;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                MatchUtils.formatScore(match.homeScore),
                style: AppTextStyles.scoreDisplay.copyWith(fontSize: 40),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  '–',
                  style: TextStyle(
                    fontSize: 32,
                    color: AppColors.onSurfaceVariant,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Text(
                MatchUtils.formatScore(match.awayScore),
                style: AppTextStyles.scoreDisplay.copyWith(fontSize: 40),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (match.isLive)
            LivePulseBadge(
              label: MatchUtils.formatMinute(match.minute, match.status),
            )
          else if (match.isFinished)
            Text('FULL TIME', style: AppTextStyles.statusBadgeMuted)
          else
            Text(
              'vs',
              style: AppTextStyles.statusBadgeMuted,
            ),
        ],
      ),
    );
  }
}
