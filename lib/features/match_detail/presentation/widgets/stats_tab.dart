import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/features/match_detail/domain/entities/match_detail.dart';
import 'package:fotmob_clone/shared/widgets/empty_state.dart';
import 'package:fotmob_clone/shared/widgets/stat_bar.dart';

class StatsTab extends StatelessWidget {
  const StatsTab({this.stats, super.key});

  final MatchStats? stats;

  @override
  Widget build(BuildContext context) {
    if (stats == null) {
      return const EmptyState(message: 'No stats available yet');
    }

    final s = stats!;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.pagePaddingH),
      children: [
        const SizedBox(height: AppSpacing.sm),
        if (s.possession.home != null && s.possession.away != null)
          _StatRow(
            child: StatBar(
              label: 'Possession %',
              homeValue: s.possession.home!,
              awayValue: s.possession.away!,
            ),
          ),
        if (s.shots.home != null && s.shots.away != null)
          _StatRow(
            child: StatBar(
              label: 'Shots',
              homeValue: s.shots.home!,
              awayValue: s.shots.away!,
            ),
          ),
        if (s.shotsOnTarget.home != null && s.shotsOnTarget.away != null)
          _StatRow(
            child: StatBar(
              label: 'On Target',
              homeValue: s.shotsOnTarget.home!,
              awayValue: s.shotsOnTarget.away!,
            ),
          ),
        if (s.xG.home != null && s.xG.away != null)
          _StatRow(
            child: StatBar(
              label: 'xG',
              homeValue: s.xG.home!,
              awayValue: s.xG.away!,
            ),
          ),
        if (s.corners.home != null && s.corners.away != null)
          _StatRow(
            child: StatBar(
              label: 'Corners',
              homeValue: s.corners.home!,
              awayValue: s.corners.away!,
            ),
          ),
        if (s.fouls.home != null && s.fouls.away != null)
          _StatRow(
            child: StatBar(
              label: 'Fouls',
              homeValue: s.fouls.home!,
              awayValue: s.fouls.away!,
            ),
          ),
        if (s.passAccuracy.home != null && s.passAccuracy.away != null)
          _StatRow(
            child: StatBar(
              label: 'Pass Accuracy %',
              homeValue: s.passAccuracy.home!,
              awayValue: s.passAccuracy.away!,
            ),
          ),
      ],
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.lg),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: child,
    );
  }
}
