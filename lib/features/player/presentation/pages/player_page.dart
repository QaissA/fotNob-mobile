import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/core/constants/app_colors.dart';
import 'package:fotmob_clone/core/constants/app_spacing.dart';
import 'package:fotmob_clone/core/constants/app_text_styles.dart';
import 'package:fotmob_clone/core/di/injection_container.dart';
import 'package:fotmob_clone/core/router/route_names.dart';
import 'package:fotmob_clone/features/player/domain/entities/person.dart';
import 'package:fotmob_clone/features/player/domain/usecases/get_person_detail.dart';
import 'package:fotmob_clone/features/player/domain/usecases/get_person_matches.dart';
import 'package:fotmob_clone/features/player/presentation/bloc/player_cubit.dart';
import 'package:fotmob_clone/features/player/presentation/bloc/player_state.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';
import 'package:fotmob_clone/features/scores/presentation/widgets/match_card.dart';
import 'package:fotmob_clone/shared/widgets/error_view.dart';
import 'package:fotmob_clone/shared/widgets/loading_skeleton.dart';
import 'package:go_router/go_router.dart';

class PlayerPage extends StatelessWidget {
  const PlayerPage({required this.playerId, super.key});

  final String playerId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          PlayerCubit(sl<GetPersonDetail>(), sl<GetPersonMatches>())
            ..load(playerId),
      child: _PlayerView(playerId: playerId),
    );
  }
}

class _PlayerView extends StatelessWidget {
  const _PlayerView({required this.playerId});

  final String playerId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlayerCubit, PlayerState>(
      builder: (context, state) {
        return switch (state) {
          PlayerInitial() || PlayerLoading() => Scaffold(
              backgroundColor: AppColors.background,
              appBar: AppBar(
                backgroundColor: AppColors.surfaceContainerLow,
                foregroundColor: AppColors.onSurface,
                title: const Text('Player'),
              ),
              body: const ScoresLoadingSkeleton(),
            ),
          PlayerError(:final message) => Scaffold(
              backgroundColor: AppColors.background,
              appBar: AppBar(
                backgroundColor: AppColors.surfaceContainerLow,
                foregroundColor: AppColors.onSurface,
                title: const Text('Player'),
              ),
              body: ErrorView(
                message: message,
                onRetry: () => context.read<PlayerCubit>().load(playerId),
              ),
            ),
          PlayerLoaded(:final person, :final matches) => _PlayerLoaded(
              person: person,
              matches: matches,
            ),
        };
      },
    );
  }
}

class _PlayerLoaded extends StatelessWidget {
  const _PlayerLoaded({required this.person, required this.matches});

  final Person person;
  final List<Match> matches;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppColors.surfaceContainerLow,
            foregroundColor: AppColors.onSurface,
            pinned: true,
            title: Text(person.name, style: AppTextStyles.appTitle),
          ),
          SliverToBoxAdapter(
            child: _PlayerHeader(person: person),
          ),
          if (matches.isNotEmpty) ...[
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.sm,
              ),
              sliver: SliverToBoxAdapter(
                child: Text(
                  'MATCHES',
                  style: AppTextStyles.leagueName,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              sliver: SliverList.separated(
                itemCount: matches.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, index) {
                  final match = matches[index];
                  return MatchCard(
                    match: match,
                    onTap: () => context.pushNamed(
                      RouteNames.matchDetail,
                      pathParameters: {'id': match.id},
                    ),
                  );
                },
              ),
            ),
          ] else
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Text(
                  'No matches available.',
                  style: TextStyle(color: AppColors.onSurfaceVariant),
                ),
              ),
            ),
          const SliverPadding(
            padding: EdgeInsets.only(bottom: AppSpacing.xxxl),
          ),
        ],
      ),
    );
  }
}

class _PlayerHeader extends StatelessWidget {
  const _PlayerHeader({required this.person});

  final Person person;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surfaceContainerLow,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _PlayerAvatar(photoUrl: person.photoUrl),
              const SizedBox(width: AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(person.name, style: AppTextStyles.appTitle),
                    if (person.position != null)
                      Text(person.position!, style: AppTextStyles.bodySmMuted),
                  ],
                ),
              ),
              if (person.shirtNumber != null)
                Text(
                  '#${person.shirtNumber}',
                  style: AppTextStyles.scoreDisplay,
                ),
            ],
          ),
          if (person.nationality != null || person.currentTeamName != null) ...[
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                if (person.nationality != null)
                  _Chip(label: person.nationality!),
                if (person.currentTeamName != null)
                  _Chip(label: person.currentTeamName!),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _PlayerAvatar extends StatelessWidget {
  const _PlayerAvatar({this.photoUrl});

  final String? photoUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(28),
      ),
      clipBehavior: Clip.antiAlias,
      child: photoUrl != null && photoUrl!.isNotEmpty
          ? Image.network(
              photoUrl!,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.person,
                color: AppColors.onSurfaceVariant,
                size: 32,
              ),
            )
          : const Icon(
              Icons.person,
              color: AppColors.onSurfaceVariant,
              size: 32,
            ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(label, style: AppTextStyles.bodySmMuted),
    );
  }
}
