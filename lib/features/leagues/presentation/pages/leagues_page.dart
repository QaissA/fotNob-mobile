import 'package:flutter/material.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/core/router/route_names.dart';
import 'package:go_router/go_router.dart';

class LeaguesPage extends StatelessWidget {
  const LeaguesPage({super.key});

  static const List<_LeagueItem> _leagues = [
    _LeagueItem(code: 'PL', name: 'Premier League', country: 'England'),
    _LeagueItem(code: 'CL', name: 'Champions League', country: 'Europe'),
    _LeagueItem(code: 'PD', name: 'La Liga', country: 'Spain'),
    _LeagueItem(code: 'BL1', name: 'Bundesliga', country: 'Germany'),
    _LeagueItem(code: 'SA', name: 'Serie A', country: 'Italy'),
    _LeagueItem(code: 'FL1', name: 'Ligue 1', country: 'France'),
    _LeagueItem(code: 'DED', name: 'Eredivisie', country: 'Netherlands'),
    _LeagueItem(code: 'PPL', name: 'Primeira Liga', country: 'Portugal'),
    _LeagueItem(code: 'ELC', name: 'Championship', country: 'England'),
    _LeagueItem(code: 'WC', name: 'World Cup', country: 'International'),
    _LeagueItem(code: 'EC', name: 'Euros', country: 'International'),
    _LeagueItem(code: 'CDR', name: 'Copa del Rey', country: 'Spain'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLow,
        title: Text('LEAGUES', style: AppTextStyles.appTitle),
        automaticallyImplyLeading: false,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        itemCount: _leagues.length,
        separatorBuilder: (_, __) => Divider(
          height: 1,
          thickness: 1,
          color: AppColors.outlineFaint,
          indent: AppSpacing.pagePaddingH,
          endIndent: AppSpacing.pagePaddingH,
        ),
        itemBuilder: (context, index) {
          final league = _leagues[index];
          return _LeagueTile(league: league);
        },
      ),
    );
  }
}

class _LeagueTile extends StatelessWidget {
  const _LeagueTile({required this.league});

  final _LeagueItem league;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.pushNamed(
        RouteNames.leagueDetail,
        pathParameters: {'code': league.code},
        extra: <String, String?>{'name': league.name, 'logoUrl': null},
      ),
      splashColor: AppColors.primary.withValues(alpha: 0.08),
      highlightColor: AppColors.primary.withValues(alpha: 0.04),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.pagePaddingH,
          vertical: AppSpacing.md,
        ),
        child: Row(
          children: [
            // Badge
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(6),
              ),
              alignment: Alignment.center,
              child: Text(
                league.code.length > 3
                    ? league.code.substring(0, 3)
                    : league.code,
                style: const TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(league.name, style: AppTextStyles.bodyMd),
                  const SizedBox(height: 2),
                  Text(league.country, style: AppTextStyles.bodySmMuted),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: AppColors.onSurfaceVariant,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

class _LeagueItem {
  const _LeagueItem({
    required this.code,
    required this.name,
    required this.country,
  });

  final String code;
  final String name;
  final String country;
}
