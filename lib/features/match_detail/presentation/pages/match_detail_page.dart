import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/core/di/injection_container.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_detail.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_events.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_lineups.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_stats.dart';
import 'package:fotmob_clone/features/match_detail/presentation/bloc/match_detail_bloc.dart';
import 'package:fotmob_clone/features/match_detail/presentation/bloc/match_detail_event.dart';
import 'package:fotmob_clone/features/match_detail/presentation/bloc/match_detail_state.dart';
import 'package:fotmob_clone/features/match_detail/presentation/widgets/lineups_tab.dart';
import 'package:fotmob_clone/features/match_detail/presentation/widgets/match_header.dart';
import 'package:fotmob_clone/features/match_detail/presentation/widgets/stats_tab.dart';
import 'package:fotmob_clone/features/match_detail/presentation/widgets/summary_tab.dart';
import 'package:fotmob_clone/features/match_detail/presentation/widgets/timeline_tab.dart';
import 'package:fotmob_clone/shared/widgets/error_view.dart';
import 'package:fotmob_clone/shared/widgets/loading_skeleton.dart';

class MatchDetailPage extends StatelessWidget {
  const MatchDetailPage({required this.matchId, super.key});

  final String matchId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MatchDetailBloc(
        getMatchDetail: sl<GetMatchDetail>(),
        getMatchEvents: sl<GetMatchEvents>(),
        getMatchStats: sl<GetMatchStats>(),
        getMatchLineups: sl<GetMatchLineups>(),
      )..add(LoadMatchDetail(matchId)),
      child: const _MatchDetailView(),
    );
  }
}

class _MatchDetailView extends StatelessWidget {
  const _MatchDetailView();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.surfaceContainerLow,
          foregroundColor: AppColors.onSurface,
          elevation: 0,
          title: const Text('Match'),
          bottom: TabBar(
            indicatorColor: AppColors.primary,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.onSurfaceVariant,
            labelStyle: AppTextStyles.navLabelActive,
            unselectedLabelStyle: AppTextStyles.navLabel,
            tabs: const [
              Tab(text: 'SUMMARY'),
              Tab(text: 'STATS'),
              Tab(text: 'LINEUPS'),
              Tab(text: 'TIMELINE'),
            ],
          ),
        ),
        body: BlocBuilder<MatchDetailBloc, MatchDetailState>(
          builder: (context, state) {
            return switch (state) {
              MatchDetailInitial() || MatchDetailLoading() =>
                const ScoresLoadingSkeleton(),
              MatchDetailError(:final message) => ErrorView(
                  message: message,
                  onRetry: () => context
                      .read<MatchDetailBloc>()
                      .add(const RefreshMatchDetail()),
                ),
              MatchDetailLoaded(:final match, :final events, :final stats) =>
                Column(
                  children: [
                    MatchHeader(match: match),
                    Expanded(
                      child: TabBarView(
                        children: [
                          SummaryTab(match: match, events: events),
                          StatsTab(stats: stats),
                          const LineupsTab(),
                          TimelineTab(events: events),
                        ],
                      ),
                    ),
                  ],
                ),
            };
          },
        ),
      ),
    );
  }
}
