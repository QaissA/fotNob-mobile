import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/features/match_detail/domain/entities/lineup.dart';
import 'package:fotmob_clone/features/match_detail/presentation/bloc/match_detail_bloc.dart';
import 'package:fotmob_clone/features/match_detail/presentation/bloc/match_detail_state.dart';
import 'package:fotmob_clone/shared/widgets/empty_state.dart';

class LineupsTab extends StatelessWidget {
  const LineupsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MatchDetailBloc, MatchDetailState>(
      builder: (context, state) {
        if (state is! MatchDetailLoaded || state.lineup == null) {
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
        final lineup = state.lineup!;
        return _LineupsContent(lineup: lineup);
      },
    );
  }
}

class _LineupsContent extends StatelessWidget {
  const _LineupsContent({required this.lineup});

  final MatchLineup lineup;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(
        top: AppSpacing.sm,
        bottom: AppSpacing.xxxl,
      ),
      children: [
        const _PitchPlaceholder(),
        const SizedBox(height: AppSpacing.lg),
        _TeamSection(team: lineup.home, isHome: true),
        const SizedBox(height: AppSpacing.md),
        _TeamSection(team: lineup.away, isHome: false),
      ],
    );
  }
}

class _TeamSection extends StatelessWidget {
  const _TeamSection({required this.team, required this.isHome});

  final TeamLineup team;
  final bool isHome;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Team header
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pagePaddingH,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            children: [
              Text(
                team.teamName.toUpperCase(),
                style: AppTextStyles.leagueName,
              ),
              if (team.formation != null) ...[
                const SizedBox(width: AppSpacing.sm),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    team.formation!,
                    style: AppTextStyles.bodySmMuted,
                  ),
                ),
              ],
            ],
          ),
        ),
        // Starting XI
        if (team.startingXI.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pagePaddingH,
              vertical: AppSpacing.xs,
            ),
            child: Text('STARTING XI', style: AppTextStyles.bodySmMuted),
          ),
          ...team.startingXI.map((p) => _PlayerRow(player: p)),
        ],
        // Substitutes
        if (team.substitutes.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pagePaddingH,
              vertical: AppSpacing.xs,
            ),
            child: Text('SUBSTITUTES', style: AppTextStyles.bodySmMuted),
          ),
          ...team.substitutes.map((p) => _PlayerRow(player: p)),
        ],
      ],
    );
  }
}

class _PlayerRow extends StatelessWidget {
  const _PlayerRow({required this.player});

  final LineupPlayer player;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pagePaddingH,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: [
          SizedBox(
            width: AppSpacing.xxl,
            child: Text(
              player.shirtNumber.toString(),
              style: AppTextStyles.bodySmMuted,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(player.name, style: AppTextStyles.bodyMd),
          ),
          if (player.position != null)
            Text(player.position!, style: AppTextStyles.bodySmMuted),
        ],
      ),
    );
  }
}

class _PitchPlaceholder extends StatelessWidget {
  const _PitchPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pagePaddingH,
      ),
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.2),
        ),
      ),
      child: CustomPaint(
        painter: _PitchPainter(),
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

    canvas.drawRect(Rect.fromLTWH(16, 16, w - 32, h - 32), paint);
    canvas.drawLine(Offset(16, h / 2), Offset(w - 16, h / 2), paint);
    canvas.drawCircle(Offset(w / 2, h / 2), 30, paint);
    canvas.drawCircle(
      Offset(w / 2, h / 2),
      3,
      paint..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
