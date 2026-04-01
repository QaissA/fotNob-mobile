import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/features/scores/domain/entities/league_group.dart';
import 'package:fotmob_clone/features/scores/presentation/widgets/match_card.dart';
import 'package:go_router/go_router.dart';

class LeagueSection extends StatefulWidget {
  const LeagueSection({required this.group, super.key});

  final LeagueGroup group;

  @override
  State<LeagueSection> createState() => _LeagueSectionState();
}

class _LeagueSectionState extends State<LeagueSection> {
  bool _expanded = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // League header
        GestureDetector(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Container(
            color: AppColors.surfaceContainerLow,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pagePaddingH,
              vertical: 12,
            ),
            child: Row(
              children: [
                if (widget.group.logoUrl != null)
                  Container(
                    width: AppSpacing.leagueLogoSize,
                    height: AppSpacing.leagueLogoSize,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceBright,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    padding: const EdgeInsets.all(4),
                    child: Image.network(
                      widget.group.logoUrl!,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                  ),
                Expanded(
                  child: Text(
                    widget.group.leagueName.toUpperCase(),
                    style: AppTextStyles.leagueName,
                  ),
                ),
                Icon(
                  _expanded ? Icons.expand_less : Icons.expand_more,
                  color: AppColors.onSurfaceVariant,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
        // Matches
        if (_expanded)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.sm,
            ),
            child: Column(
              children: widget.group.matches.map((match) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: MatchCard(
                    match: match,
                    onTap: () => context.push('/match/${match.id}'),
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}
