import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/core/di/injection_container.dart';
import 'package:fotmob_clone/core/utils/date_utils.dart';
import 'package:fotmob_clone/features/scores/domain/usecases/get_matches_by_date.dart';
import 'package:fotmob_clone/features/scores/presentation/bloc/scores_bloc.dart';
import 'package:fotmob_clone/features/scores/presentation/bloc/scores_event.dart';
import 'package:fotmob_clone/features/scores/presentation/bloc/scores_state.dart';
import 'package:fotmob_clone/features/scores/presentation/widgets/date_picker_strip.dart';
import 'package:fotmob_clone/features/scores/presentation/widgets/league_section.dart';
import 'package:fotmob_clone/shared/widgets/empty_state.dart';
import 'package:fotmob_clone/shared/widgets/error_view.dart';
import 'package:fotmob_clone/shared/widgets/loading_skeleton.dart';
import 'package:go_router/go_router.dart';

class ScoresPage extends StatelessWidget {
  const ScoresPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ScoresBloc(
        getMatchesByDate: sl<GetMatchesByDate>(),
        socketClient: sl(),
      )..add(LoadMatchesByDate(DateTime.now())),
      child: const _ScoresView(),
    );
  }
}

class _ScoresView extends StatelessWidget {
  const _ScoresView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          BlocBuilder<ScoresBloc, ScoresState>(
            builder: (context, state) {
              return CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // Top app bar space
                  const SliverToBoxAdapter(
                    child: SizedBox(
                      height: AppSpacing.appBarHeight + AppSpacing.dateStripHeight,
                    ),
                  ),
                  // Content
                  if (state is ScoresLoading)
                    const SliverToBoxAdapter(
                      child: ScoresLoadingSkeleton(),
                    )
                  else if (state is ScoresError)
                    SliverFillRemaining(
                      child: ErrorView(
                        message: state.message,
                        onRetry: () =>
                            context.read<ScoresBloc>().add(const RefreshScores()),
                      ),
                    )
                  else if (state is ScoresLoaded) ...[
                    if (state.groups.isEmpty)
                      SliverFillRemaining(
                        child: EmptyState(
                          message:
                              'No matches today.\nCheck back tomorrow!',
                          icon: Icons.sports_soccer,
                        ),
                      )
                    else
                      SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final group = state.groups[index];
                            return Padding(
                              padding: const EdgeInsets.only(
                                bottom: AppSpacing.xl,
                              ),
                              child: LeagueSection(group: group),
                            );
                          },
                          childCount: state.groups.length,
                        ),
                      ),
                    const SliverToBoxAdapter(
                      child: SizedBox(height: AppSpacing.xxxl),
                    ),
                  ],
                ],
              );
            },
          ),
          // Sticky top app bar + date strip
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Column(
              children: [
                _AppBar(),
                BlocBuilder<ScoresBloc, ScoresState>(
                  buildWhen: (prev, curr) => curr is ScoresLoaded,
                  builder: (context, state) {
                    final selectedDate = state is ScoresLoaded
                        ? state.selectedDate
                        : DateTime.now();
                    return DatePickerStrip(
                      selectedDate: selectedDate,
                      onDateSelected: (date) => context
                          .read<ScoresBloc>()
                          .add(LoadMatchesByDate(date)),
                    );
                  },
                ),
              ],
            ),
          ),
          // FAB
          Positioned(
            bottom: AppSpacing.bottomNavHeight + AppSpacing.lg,
            right: AppSpacing.pagePaddingH,
            child: FloatingActionButton(
              onPressed: () => context.push('/search'),
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.onPrimary,
              shape: const CircleBorder(),
              child: const Icon(Icons.filter_list),
            ),
          ),
        ],
      ),
    );
  }
}

class _AppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: AppSpacing.appBarHeight,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.surfaceContainerLow,
                AppColors.headerGlass,
              ],
            ),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pagePaddingH,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () => context.push('/search'),
                icon: const Icon(Icons.search, color: AppColors.primary),
              ),
              BlocSelector<ScoresBloc, ScoresState, DateTime>(
                selector: (state) =>
                    state is ScoresLoaded ? state.selectedDate : DateTime.now(),
                builder: (context, date) => Text(
                  AppDateUtils.formatMonthYear(date),
                  style: AppTextStyles.appTitle,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.calendar_today_outlined,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
