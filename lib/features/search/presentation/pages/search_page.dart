import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/core/di/injection_container.dart';
import 'package:fotmob_clone/core/router/route_names.dart';
import 'package:fotmob_clone/features/leagues/domain/entities/competition.dart';
import 'package:fotmob_clone/features/player/domain/entities/person.dart';
import 'package:fotmob_clone/features/search/domain/usecases/search_query.dart';
import 'package:fotmob_clone/features/search/presentation/bloc/search_cubit.dart';
import 'package:fotmob_clone/features/search/presentation/bloc/search_state.dart';
import 'package:fotmob_clone/features/team/domain/entities/team.dart';
import 'package:fotmob_clone/shared/widgets/loading_skeleton.dart';
import 'package:fotmob_clone/shared/widgets/team_logo.dart';
import 'package:go_router/go_router.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SearchCubit(sl<SearchQuery>()),
      child: const _SearchView(),
    );
  }
}

class _SearchView extends StatefulWidget {
  const _SearchView();

  @override
  State<_SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<_SearchView> {
  final _controller = TextEditingController();
  final _debounce = _Debouncer(milliseconds: 400);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce.run(() {
      if (mounted) {
        context.read<SearchCubit>().search(value);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceContainerLow,
        foregroundColor: AppColors.onSurface,
        title: TextField(
          controller: _controller,
          autofocus: true,
          style: AppTextStyles.bodyMd,
          onChanged: _onChanged,
          decoration: InputDecoration(
            hintText: 'Search players, teams, leagues\u2026',
            hintStyle: const TextStyle(color: AppColors.onSurfaceVariant),
            border: InputBorder.none,
            suffixIcon: BlocBuilder<SearchCubit, SearchState>(
              builder: (context, state) {
                if (_controller.text.isEmpty) return const SizedBox.shrink();
                return IconButton(
                  icon: const Icon(Icons.clear, color: AppColors.onSurfaceVariant),
                  onPressed: () {
                    _controller.clear();
                    context.read<SearchCubit>().clear();
                  },
                );
              },
            ),
          ),
        ),
      ),
      body: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          return switch (state) {
            SearchIdle() => const Center(
                child: Text(
                  'Type to search players, teams or leagues',
                  style: TextStyle(color: AppColors.onSurfaceVariant),
                ),
              ),
            SearchLoading() => const ScoresLoadingSkeleton(),
            SearchError(:final message) => Center(
                child: Text(
                  message,
                  style: const TextStyle(color: AppColors.onSurfaceVariant),
                  textAlign: TextAlign.center,
                ),
              ),
            SearchLoaded(:final results) when results.isEmpty => const Center(
                child: Text(
                  'No results found',
                  style: TextStyle(color: AppColors.onSurfaceVariant),
                ),
              ),
            SearchLoaded(:final results) => ListView(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.sm,
                ),
                children: [
                  if (results.players.isNotEmpty) ...[
                    _SectionHeader(title: 'PLAYERS'),
                    ...results.players
                        .map((p) => _PlayerTile(player: p)),
                  ],
                  if (results.teams.isNotEmpty) ...[
                    _SectionHeader(title: 'TEAMS'),
                    ...results.teams.map((t) => _TeamTile(team: t)),
                  ],
                  if (results.leagues.isNotEmpty) ...[
                    _SectionHeader(title: 'LEAGUES'),
                    ...results.leagues
                        .map((l) => _LeagueTile(league: l)),
                  ],
                  const SizedBox(height: AppSpacing.xxxl),
                ],
              ),
          };
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pagePaddingH,
        vertical: AppSpacing.sm,
      ),
      child: Text(title, style: AppTextStyles.leagueName),
    );
  }
}

class _PlayerTile extends StatelessWidget {
  const _PlayerTile({required this.player});

  final Person player;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppColors.surfaceContainerHigh,
        backgroundImage: player.photoUrl != null && player.photoUrl!.isNotEmpty
            ? NetworkImage(player.photoUrl!)
            : null,
        child: player.photoUrl == null || player.photoUrl!.isEmpty
            ? const Icon(Icons.person, color: AppColors.onSurfaceVariant)
            : null,
      ),
      title: Text(player.name, style: AppTextStyles.bodyMd),
      subtitle: player.position != null
          ? Text(player.position!, style: AppTextStyles.bodySmMuted)
          : null,
      trailing: const Icon(
        Icons.chevron_right,
        color: AppColors.onSurfaceVariant,
        size: 20,
      ),
      onTap: () => context.pushNamed(
        RouteNames.player,
        pathParameters: {'id': player.id},
      ),
    );
  }
}

class _TeamTile extends StatelessWidget {
  const _TeamTile({required this.team});

  final Team team;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: TeamLogo(logoUrl: team.crest, size: 36),
      title: Text(team.name, style: AppTextStyles.bodyMd),
      subtitle: team.country != null
          ? Text(team.country!, style: AppTextStyles.bodySmMuted)
          : null,
      trailing: const Icon(
        Icons.chevron_right,
        color: AppColors.onSurfaceVariant,
        size: 20,
      ),
      onTap: () => context.pushNamed(
        RouteNames.team,
        pathParameters: {'id': team.id},
      ),
    );
  }
}

class _LeagueTile extends StatelessWidget {
  const _LeagueTile({required this.league});

  final Competition league;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(6),
        ),
        child: league.logoUrl != null
            ? Image.network(
                league.logoUrl!,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.emoji_events_outlined,
                  color: AppColors.onSurfaceVariant,
                  size: 20,
                ),
              )
            : const Icon(
                Icons.emoji_events_outlined,
                color: AppColors.onSurfaceVariant,
                size: 20,
              ),
      ),
      title: Text(league.name, style: AppTextStyles.bodyMd),
      subtitle: Text(league.country, style: AppTextStyles.bodySmMuted),
      trailing: const Icon(
        Icons.chevron_right,
        color: AppColors.onSurfaceVariant,
        size: 20,
      ),
      onTap: () => context.pushNamed(
        RouteNames.leagueDetail,
        pathParameters: {'code': league.code},
        extra: <String, String?>{'name': league.name, 'logoUrl': league.logoUrl},
      ),
    );
  }
}

// Simple debouncer utility
class _Debouncer {
  _Debouncer({required this.milliseconds});

  final int milliseconds;
  Timer? _timer;

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }
}
