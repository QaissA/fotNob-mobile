import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';

class StatBar extends StatelessWidget {
  const StatBar({
    required this.label,
    required this.homeValue,
    required this.awayValue,
    super.key,
  });

  final String label;
  final double homeValue;
  final double awayValue;

  @override
  Widget build(BuildContext context) {
    final total = homeValue + awayValue;
    final homeFraction = total == 0 ? 0.5 : homeValue / total;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              homeValue.toStringAsFixed(homeValue % 1 == 0 ? 0 : 1),
              style: AppTextStyles.bodyMd,
            ),
            Text(label, style: AppTextStyles.bodySmMuted),
            Text(
              awayValue.toStringAsFixed(awayValue % 1 == 0 ? 0 : 1),
              style: AppTextStyles.bodyMd,
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: Row(
            children: [
              Expanded(
                flex: (homeFraction * 100).round(),
                child: Container(height: 6, color: AppColors.primary),
              ),
              Expanded(
                flex: ((1 - homeFraction) * 100).round(),
                child: Container(
                  height: 6,
                  color: AppColors.onSurface.withValues(alpha: 0.3),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
