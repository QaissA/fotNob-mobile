import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/features/match_detail/domain/entities/match_detail.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

class SummaryTab extends StatelessWidget {
  const SummaryTab({
    required this.match,
    required this.events,
    super.key,
  });

  final Match match;
  final List<MatchEvent> events;

  @override
  Widget build(BuildContext context) {
    final goals = events.where(
      (e) =>
          e.type == 'GOAL' ||
          e.type == 'OWN_GOAL' ||
          e.type == 'PENALTY_SCORED',
    );
    final cards = events.where(
      (e) =>
          e.type == 'YELLOW_CARD' ||
          e.type == 'RED_CARD' ||
          e.type == 'SECOND_YELLOW',
    );

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.pagePaddingH),
      children: [
        if (goals.isNotEmpty) ...[
          _SectionHeader(title: 'Goals'),
          ...goals.map((e) => _EventRow(event: e, match: match)),
          const SizedBox(height: AppSpacing.xl),
        ],
        if (cards.isNotEmpty) ...[
          _SectionHeader(title: 'Bookings'),
          ...cards.map((e) => _EventRow(event: e, match: match)),
        ],
        if (events.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: Text(
                'No events yet',
                style: TextStyle(color: AppColors.onSurfaceVariant),
              ),
            ),
          ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Text(
        title.toUpperCase(),
        style: AppTextStyles.leagueName.copyWith(
          color: AppColors.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _EventRow extends StatelessWidget {
  const _EventRow({required this.event, required this.match});

  final MatchEvent event;
  final Match match;

  @override
  Widget build(BuildContext context) {
    final isHomeEvent = event.teamId == match.homeTeam.id;
    final icon = _iconForType(event.type);
    final color = _colorForType(event.type);

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          if (isHomeEvent) ...[
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 8),
            Text(
              "${event.minute}'",
              style: AppTextStyles.statusBadge,
            ),
            const Spacer(),
          ] else ...[
            const Spacer(),
            Text(
              "${event.minute}'",
              style: AppTextStyles.statusBadge,
            ),
            const SizedBox(width: 8),
            Icon(icon, color: color, size: 16),
          ],
        ],
      ),
    );
  }

  IconData _iconForType(String type) {
    return switch (type) {
      'GOAL' || 'PENALTY_SCORED' => Icons.sports_soccer,
      'OWN_GOAL' => Icons.sports_soccer,
      'YELLOW_CARD' || 'SECOND_YELLOW' => Icons.square,
      'RED_CARD' => Icons.square,
      _ => Icons.circle,
    };
  }

  Color _colorForType(String type) {
    return switch (type) {
      'GOAL' || 'PENALTY_SCORED' => AppColors.primary,
      'OWN_GOAL' => AppColors.onSurfaceVariant,
      'YELLOW_CARD' || 'SECOND_YELLOW' => AppColors.secondaryContainer,
      'RED_CARD' => AppColors.tertiaryContainer,
      _ => AppColors.onSurfaceVariant,
    };
  }
}
