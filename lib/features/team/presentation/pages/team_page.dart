import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/core/di/injection_container.dart';
import 'package:fotmob_clone/core/router/route_names.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';
import 'package:fotmob_clone/features/scores/presentation/widgets/match_card.dart';
import 'package:fotmob_clone/features/team/domain/entities/team.dart';
import 'package:fotmob_clone/features/team/domain/usecases/get_team_detail.dart';
import 'package:fotmob_clone/features/team/domain/usecases/get_team_matches.dart';
import 'package:fotmob_clone/features/team/presentation/bloc/team_cubit.dart';
import 'package:fotmob_clone/features/team/presentation/bloc/team_state.dart';
import 'package:fotmob_clone/shared/widgets/error_view.dart';
import 'package:fotmob_clone/shared/widgets/loading_skeleton.dart';
import 'package:fotmob_clone/shared/widgets/team_logo.dart';
import 'package:go_router/go_router.dart';

class TeamPage extends StatelessWidget {
  const TeamPage({required this.teamId, super.key});

  final String teamId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TeamCubit(sl<GetTeamDetail>(), sl<GetTeamMatches>())
        ..load(teamId),
      child: _TeamView(teamId: teamId),
    );
  }
}

class _TeamView extends StatelessWidget {
  const _TeamView({required this.teamId});

  final String teamId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TeamCubit, TeamState>(
      builder: (context, state) {
        return switch (state) {
          TeamInitial() || TeamLoading() => Scaffold(
              backgroundColor: AppColors.background,
              appBar: AppBar(
                backgroundColor: AppColors.surfaceContainerLow,
                foregroundColor: AppColors.onSurface,
                title: const Text('Team'),
              ),
              body: const ScoresLoadingSkeleton(),
            ),
          TeamError(:final message) => Scaffold(
              backgroundColor: AppColors.background,
              appBar: AppBar(
                backgroundColor: AppColors.surfaceContainerLow,
                foregroundColor: AppColors.onSurface,
                title: const Text('Team'),
              ),
              body: ErrorView(
                message: message,
                onRetry: () => context.read<TeamCubit>().load(teamId),
              ),
            ),
          TeamLoaded(:final team, :final matches) => _TeamLoaded(
              team: team,
              matches: matches,
            ),
        };
      },
    );
  }
}

class _TeamLoaded extends StatelessWidget {
  const _TeamLoaded({required this.team, required this.matches});

  final Team team;
  final List<Match> matches;

  @override
  Widget build(BuildContext context) {
    final grouped = <String, List<SquadMember>>{};
    for (final member in team.squad) {
      final pos = member.position ?? 'Other';
      grouped.putIfAbsent(pos, () => []).add(member);
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: NestedScrollView(
          headerSliverBuilder: (context, _) => [
            SliverAppBar(
              backgroundColor: AppColors.surfaceContainerLow,
              foregroundColor: AppColors.onSurface,
              expandedHeight: 140,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: _TeamHeader(team: team),
              ),
              title: Text(
                team.shortName.toUpperCase(),
                style: AppTextStyles.appTitle,
              ),
              bottom: TabBar(
                indicatorColor: AppColors.primary,
                indicatorWeight: 2,
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.onSurfaceVariant,
                labelStyle: AppTextStyles.navLabelActive,
                unselectedLabelStyle: AppTextStyles.navLabel,
                tabs: const [
                  Tab(text: 'SQUAD'),
                  Tab(text: 'MATCHES'),
                ],
              ),
            ),
          ],
          body: TabBarView(
            children: [
              _SquadTab(grouped: grouped),
              _MatchesTab(matches: matches),
            ],
          ),
        ),
      ),
    );
  }
}

class _TeamHeader extends StatelessWidget {
  const _TeamHeader({required this.team});

  final Team team;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surfaceContainerLow,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xxxl + AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      child: Row(
        children: [
          TeamLogo(logoUrl: team.crest, size: 56),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(team.name, style: AppTextStyles.appTitle),
                if (team.country != null)
                  Text(team.country!, style: AppTextStyles.bodySmMuted),
                if (team.venue != null)
                  Text(team.venue!, style: AppTextStyles.bodySmMuted),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SquadTab extends StatelessWidget {
  const _SquadTab({required this.grouped});

  final Map<String, List<SquadMember>> grouped;

  static const _order = [
    'Goalkeeper',
    'Defender',
    'Midfielder',
    'Forward',
  ];

  @override
  Widget build(BuildContext context) {
    if (grouped.isEmpty) {
      return const Center(
        child: Text(
          'Squad not available.',
          style: TextStyle(color: AppColors.onSurfaceVariant),
        ),
      );
    }

    final orderedKeys = [
      ..._order.where(grouped.containsKey),
      ...grouped.keys.where((k) => !_order.contains(k)),
    ];

    return ListView.builder(
      padding: const EdgeInsets.only(
        top: AppSpacing.sm,
        bottom: AppSpacing.xxxl,
      ),
      itemCount: orderedKeys.length,
      itemBuilder: (context, index) {
        final position = orderedKeys[index];
        final members = grouped[position]!;
        return _PositionGroup(position: position, members: members);
      },
    );
  }
}

class _PositionGroup extends StatelessWidget {
  const _PositionGroup({required this.position, required this.members});

  final String position;
  final List<SquadMember> members;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          child: Text(
            position.toUpperCase(),
            style: AppTextStyles.leagueName,
          ),
        ),
        ...members.map((m) => _SquadMemberTile(member: m)),
        const SizedBox(height: AppSpacing.md),
      ],
    );
  }
}

class _SquadMemberTile extends StatelessWidget {
  const _SquadMemberTile({required this.member});

  final SquadMember member;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.pushNamed(RouteNames.player, pathParameters: {'id': member.id}),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            SizedBox(
              width: AppSpacing.xxl,
              child: Text(
                member.shirtNumber?.toString() ?? '—',
                style: AppTextStyles.bodySmMuted,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(member.name, style: AppTextStyles.bodyMd),
            ),
            if (member.nationality != null)
              Text(member.nationality!, style: AppTextStyles.bodySmMuted),
          ],
        ),
      ),
    );
  }
}

class _MatchesTab extends StatelessWidget {
  const _MatchesTab({required this.matches});

  final List<Match> matches;

  @override
  Widget build(BuildContext context) {
    if (matches.isEmpty) {
      return const Center(
        child: Text(
          'No matches available.',
          style: TextStyle(color: AppColors.onSurfaceVariant),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      itemCount: matches.length,
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) {
        final match = matches[index];
        return MatchCard(
          match: match,
          onTap: () => context.pushNamed(RouteNames.matchDetail, pathParameters: {'id': match.id}),
        );
      },
    );
  }
}
