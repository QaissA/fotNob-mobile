import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/shared/widgets/empty_state.dart';

class LineupsTab extends StatelessWidget {
  const LineupsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.pagePaddingH),
      children: const [
        _PitchPlaceholder(),
        SizedBox(height: AppSpacing.xl),
        EmptyState(
          message: 'Lineups will appear here\nonce confirmed',
          icon: Icons.people_outline,
        ),
      ],
    );
  }
}

class _PitchPlaceholder extends StatelessWidget {
  const _PitchPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 320,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.2),
        ),
      ),
      child: CustomPaint(
        painter: _PitchPainter(),
        child: const Center(
          child: Text(
            'Pitch',
            style: TextStyle(color: AppColors.onSurfaceVariant),
          ),
        ),
      ),
    );
  }
}

class _PitchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.outlineVariant.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final w = size.width;
    final h = size.height;

    // Outer border
    canvas.drawRect(Rect.fromLTWH(16, 16, w - 32, h - 32), paint);

    // Centre line
    canvas.drawLine(Offset(16, h / 2), Offset(w - 16, h / 2), paint);

    // Centre circle
    canvas.drawCircle(Offset(w / 2, h / 2), 40, paint);

    // Centre spot
    canvas.drawCircle(
      Offset(w / 2, h / 2),
      3,
      paint..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
