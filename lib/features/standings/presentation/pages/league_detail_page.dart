import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/core/di/injection_container.dart';
import 'package:fotmob_clone/features/scores/presentation/widgets/league_section.dart';
import 'package:fotmob_clone/features/standings/domain/usecases/get_competition_matches.dart';
import 'package:fotmob_clone/features/standings/domain/usecases/get_standings.dart';
import 'package:fotmob_clone/features/standings/presentation/bloc/league_matches_cubit.dart';
import 'package:fotmob_clone/features/standings/presentation/bloc/league_matches_state.dart';
import 'package:fotmob_clone/features/standings/presentation/bloc/standings_cubit.dart';
import 'package:fotmob_clone/features/standings/presentation/bloc/standings_state.dart';
import 'package:fotmob_clone/features/standings/presentation/widgets/standings_table.dart';
import 'package:fotmob_clone/shared/widgets/error_view.dart';
import 'package:fotmob_clone/shared/widgets/loading_skeleton.dart';
import 'package:go_router/go_router.dart';

class LeagueDetailPage extends StatelessWidget {
  const LeagueDetailPage({
    required this.code,
    this.name,
    this.logoUrl,
    super.key,
  });

  final String code;
  final String? name;
  final String? logoUrl;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => StandingsCubit(sl<GetStandings>())..load(code),
        ),
        BlocProvider(
          create: (_) =>
              LeagueMatchesCubit(sl<GetCompetitionMatches>())..load(code),
        ),
      ],
      child: _LeagueDetailView(code: code, name: name, logoUrl: logoUrl),
    );
  }
}

class _LeagueDetailView extends StatelessWidget {
  const _LeagueDetailView({
    required this.code,
    this.name,
    this.logoUrl,
  });

  final String code;
  final String? name;
  final String? logoUrl;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.surfaceContainerLow,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.onSurface),
            onPressed: () => context.pop(),
          ),
          title: Row(
            children: [
              if (logoUrl != null) ...[
                SizedBox(
                  width: AppSpacing.leagueLogoSize,
                  height: AppSpacing.leagueLogoSize,
                  child: Image.network(
                    logoUrl!,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
              Text(
                name?.toUpperCase() ?? code,
                style: AppTextStyles.appTitle,
              ),
            ],
          ),
          bottom: TabBar(
            indicatorColor: AppColors.primary,
            indicatorWeight: 2,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.onSurfaceVariant,
            labelStyle: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
            unselectedLabelStyle: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 13,
              fontWeight: FontWeight.w500,
              letterSpacing: 1.2,
            ),
            tabs: const [
              Tab(text: 'STANDINGS'),
              Tab(text: 'MATCHES'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _StandingsTab(code: code),
            _MatchesTab(code: code),
          ],
        ),
      ),
    );
  }
}

class _StandingsTab extends StatelessWidget {
  const _StandingsTab({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StandingsCubit, StandingsState>(
      builder: (context, state) {
        if (state is StandingsLoading || state is StandingsInitial) {
          return const ScoresLoadingSkeleton();
        }
        if (state is StandingsError) {
          return ErrorView(
            message: state.message,
            onRetry: () => context.read<StandingsCubit>().load(code),
          );
        }
        if (state is StandingsLoaded) {
          if (state.entries.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: AppSpacing.md),
                  const Text(
                    'Fetching standings data…',
                    style: TextStyle(color: AppColors.onSurfaceVariant),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextButton(
                    onPressed: () =>
                        context.read<StandingsCubit>().load(code),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }
          return SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: AppSpacing.sm),
                StandingsTable(entries: state.entries),
                const SizedBox(height: AppSpacing.xxxl),
              ],
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class _MatchesTab extends StatelessWidget {
  const _MatchesTab({required this.code});

  final String code;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeagueMatchesCubit, LeagueMatchesState>(
      builder: (context, state) {
        if (state is LeagueMatchesLoading || state is LeagueMatchesInitial) {
          return const ScoresLoadingSkeleton();
        }
        if (state is LeagueMatchesError) {
          return ErrorView(
            message: state.message,
            onRetry: () => context.read<LeagueMatchesCubit>().load(code),
          );
        }
        if (state is LeagueMatchesLoaded) {
          if (state.groups.isEmpty) {
            return const Center(
              child: Text(
                'No matches available.',
                style: TextStyle(color: AppColors.onSurfaceVariant),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.only(
              top: AppSpacing.sm,
              bottom: AppSpacing.xxxl,
            ),
            itemCount: state.groups.length,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xl),
              child: LeagueSection(group: state.groups[index]),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
