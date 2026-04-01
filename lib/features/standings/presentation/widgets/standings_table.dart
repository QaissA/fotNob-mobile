import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/features/standings/domain/entities/standing_entry.dart';

class StandingsTable extends StatelessWidget {
  const StandingsTable({required this.entries, super.key});

  final List<StandingEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _Header(),
        Divider(height: 1, thickness: 1, color: AppColors.outlineFaint),
        ...entries.map(
          (entry) => Column(
            children: [
              _StandingRow(entry: entry),
              Divider(height: 1, thickness: 1, color: AppColors.outlineFaint),
            ],
          ),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pagePaddingH,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: [
          const SizedBox(width: 20), // position column
          const SizedBox(width: AppSpacing.teamLogoSize + AppSpacing.sm),
          const Expanded(child: SizedBox()),
          _headerCell('P'),
          _headerCell('W'),
          _headerCell('D'),
          _headerCell('L'),
          _headerCell('GD'),
          _headerCell('Pts', bold: true),
        ],
      ),
    );
  }

  Widget _headerCell(String label, {bool bold = false}) {
    return SizedBox(
      width: 28,
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: AppTextStyles.labelSm.copyWith(
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
          color: AppColors.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _StandingRow extends StatelessWidget {
  const _StandingRow({required this.entry});

  final StandingEntry entry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pagePaddingH,
        vertical: 10,
      ),
      child: Row(
        children: [
          // Position
          SizedBox(
            width: 20,
            child: Text(
              '${entry.position}',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySmMuted,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          // Team logo
          SizedBox(
            width: AppSpacing.teamLogoSize,
            height: AppSpacing.teamLogoSize,
            child: entry.team.logoUrl != null
                ? Image.network(
                    entry.team.logoUrl!,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => _fallbackLogo(),
                  )
                : _fallbackLogo(),
          ),
          const SizedBox(width: AppSpacing.sm),
          // Team name
          Expanded(
            child: Text(
              entry.team.shortName.isNotEmpty
                  ? entry.team.shortName
                  : entry.team.name,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.bodyMd,
            ),
          ),
          // Stats
          _statCell('${entry.played}'),
          _statCell('${entry.won}'),
          _statCell('${entry.drawn}'),
          _statCell('${entry.lost}'),
          _statCell(
            entry.goalDifference >= 0
                ? '+${entry.goalDifference}'
                : '${entry.goalDifference}',
            color: entry.goalDifference > 0
                ? AppColors.primary
                : entry.goalDifference < 0
                    ? AppColors.tertiaryContainer
                    : null,
          ),
          _statCell('${entry.points}', bold: true),
        ],
      ),
    );
  }

  Widget _statCell(String value, {bool bold = false, Color? color}) {
    return SizedBox(
      width: 28,
      child: Text(
        value,
        textAlign: TextAlign.center,
        style: AppTextStyles.bodySmMuted.copyWith(
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
          color: color ?? AppColors.onSurface,
          fontSize: bold ? 13 : 12,
        ),
      ),
    );
  }

  Widget _fallbackLogo() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        shape: BoxShape.circle,
      ),
    );
  }
}
