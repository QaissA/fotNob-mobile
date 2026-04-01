import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/features/match_detail/domain/entities/match_detail.dart';
import 'package:fotmob_clone/shared/widgets/empty_state.dart';

class TimelineTab extends StatelessWidget {
  const TimelineTab({required this.events, super.key});

  final List<MatchEvent> events;

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return const EmptyState(
        message: 'No events yet',
        icon: Icons.timeline,
      );
    }

    final sorted = [...events]..sort((a, b) => a.minute.compareTo(b.minute));

    return ListView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pagePaddingH,
        vertical: AppSpacing.sm,
      ),
      itemCount: sorted.length,
      itemBuilder: (context, index) => _TimelineItem(event: sorted[index]),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({required this.event});

  final MatchEvent event;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Minute
          SizedBox(
            width: 40,
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 12, right: 8),
                child: Text(
                  "${event.minute}'",
                  style: AppTextStyles.statusBadge,
                ),
              ),
            ),
          ),
          // Timeline line + dot
          Column(
            children: [
              Container(
                width: 2,
                height: 12,
                color: AppColors.outlineVariant.withValues(alpha: 0.3),
              ),
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: _colorForType(event.type),
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(
                child: Container(
                  width: 2,
                  color: AppColors.outlineVariant.withValues(alpha: 0.3),
                ),
              ),
            ],
          ),
          const SizedBox(width: AppSpacing.sm),
          // Event description
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 6),
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                _labelForType(event.type),
                style: AppTextStyles.bodyMd,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _colorForType(String type) {
    return switch (type) {
      'GOAL' || 'PENALTY_SCORED' => AppColors.primary,
      'OWN_GOAL' => AppColors.onSurfaceVariant,
      'YELLOW_CARD' || 'SECOND_YELLOW' => AppColors.secondaryContainer,
      'RED_CARD' => AppColors.tertiaryContainer,
      'SUBSTITUTION' => AppColors.onSurfaceVariant,
      _ => AppColors.outline,
    };
  }

  String _labelForType(String type) {
    return switch (type) {
      'GOAL' => 'Goal',
      'OWN_GOAL' => 'Own Goal',
      'PENALTY_SCORED' => 'Penalty Goal',
      'PENALTY_MISSED' => 'Penalty Missed',
      'YELLOW_CARD' => 'Yellow Card',
      'SECOND_YELLOW' => 'Second Yellow',
      'RED_CARD' => 'Red Card',
      'SUBSTITUTION' => 'Substitution',
      'VAR_REVIEW' => 'VAR Review',
      _ => type,
    };
  }
}
