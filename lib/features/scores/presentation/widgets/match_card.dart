import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/core/router/route_names.dart';
import 'package:fotmob_clone/core/utils/date_utils.dart';
import 'package:fotmob_clone/core/utils/match_utils.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';
import 'package:fotmob_clone/shared/widgets/live_pulse_badge.dart';
import 'package:fotmob_clone/shared/widgets/team_logo.dart';
import 'package:go_router/go_router.dart';

class MatchCard extends StatelessWidget {
  const MatchCard({required this.match, this.onTap, super.key});

  final Match match;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(AppSpacing.xl),
        decoration: BoxDecoration(
          color: match.isLive
              ? AppColors.surfaceContainerHigh
              : AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Opacity(
          opacity: match.isFinished ? 0.8 : 1.0,
          child: Row(
            children: [
              Expanded(child: _TeamsColumn(match: match)),
              const SizedBox(width: 16),
              VerticalDivider(
                width: 1,
                thickness: 1,
                color: AppColors.outlineVariant.withValues(alpha: 0.15),
              ),
              const SizedBox(width: 24),
              _ScoreColumn(match: match),
            ],
          ),
        ),
      ),
    );
  }
}

class _TeamsColumn extends StatelessWidget {
  const _TeamsColumn({required this.match});

  final Match match;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _TeamRow(
          team: match.homeTeam,
          showCard: _teamHasCard(match, isHome: true),
          cardColor: _teamCardColor(match, isHome: true),
        ),
        const SizedBox(height: 16),
        _TeamRow(
          team: match.awayTeam,
          showCard: _teamHasCard(match, isHome: false),
          cardColor: _teamCardColor(match, isHome: false),
        ),
      ],
    );
  }

  // Stub — in real app, discipline data comes from match events
  bool _teamHasCard(Match match, {required bool isHome}) => false;
  Color? _teamCardColor(Match match, {required bool isHome}) => null;
}

class _TeamRow extends StatelessWidget {
  const _TeamRow({
    required this.team,
    this.showCard = false,
    this.cardColor,
  });

  final TeamSummary team;
  final bool showCard;
  final Color? cardColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TeamLogo(
          logoUrl: team.logoUrl,
          onTap: () => context.pushNamed(
            RouteNames.team,
            pathParameters: {'id': team.id},
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            team.name,
            style: AppTextStyles.teamName,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (showCard && cardColor != null) ...[
          const SizedBox(width: 8),
          _DisciplinaryCard(color: cardColor!),
        ],
      ],
    );
  }
}

class _DisciplinaryCard extends StatelessWidget {
  const _DisciplinaryCard({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSpacing.disciplinaryCardW,
      height: AppSpacing.disciplinaryCardH,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

class _ScoreColumn extends StatelessWidget {
  const _ScoreColumn({required this.match});

  final Match match;

  @override
  Widget build(BuildContext context) {
    if (match.isScheduled) {
      return _UpcomingScore(match: match);
    }
    return Column(
      children: [
        _ScoreText(
          score: match.homeScore,
          isLive: match.isLive,
        ),
        const SizedBox(height: 8),
        _ScoreText(
          score: match.awayScore,
          isLive: match.isLive,
        ),
        const SizedBox(height: 8),
        if (match.isLive)
          LivePulseBadge(
            label: MatchUtils.formatMinute(match.minute, match.status),
          )
        else
          Text(
            'FT',
            style: AppTextStyles.statusBadgeMuted,
          ),
      ],
    );
  }
}

class _ScoreText extends StatelessWidget {
  const _ScoreText({required this.score, required this.isLive});

  final int score;
  final bool isLive;

  @override
  Widget build(BuildContext context) {
    return Text(
      score.toString(),
      style: isLive ? AppTextStyles.scoreDisplay : AppTextStyles.scoreDisplayMuted,
    );
  }
}

class _UpcomingScore extends StatelessWidget {
  const _UpcomingScore({required this.match});

  final Match match;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          AppDateUtils.formatKickoffTime(match.kickoffTime),
          style: AppTextStyles.kickoffTime,
        ),
        const SizedBox(height: 2),
        Text(
          AppDateUtils.formatMatchDate(match.kickoffTime),
          style: AppTextStyles.labelSm,
        ),
      ],
    );
  }
}
