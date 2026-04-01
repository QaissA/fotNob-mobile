import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/core/network/socket_client.dart';
import 'package:fotmob_clone/features/scores/domain/entities/league_group.dart';
import 'package:fotmob_clone/features/scores/domain/usecases/get_matches_by_date.dart';
import 'package:fotmob_clone/features/scores/presentation/bloc/scores_event.dart';
import 'package:fotmob_clone/features/scores/presentation/bloc/scores_state.dart';

class ScoresBloc extends Bloc<ScoresEvent, ScoresState> {
  ScoresBloc({
    required GetMatchesByDate getMatchesByDate,
    required SocketClient socketClient,
  })  : _getMatchesByDate = getMatchesByDate,
        _socketClient = socketClient,
        super(const ScoresInitial()) {
    on<LoadMatchesByDate>(_onLoadMatchesByDate);
    on<RefreshScores>(_onRefreshScores);
    on<ToggleFavouritesOnly>(_onToggleFavourites);
    on<LiveMatchEventReceived>(_onLiveMatchEvent);
    _socketSub = socketClient.matchEvents.listen(
      (event) => add(LiveMatchEventReceived(event)),
    );
  }

  final GetMatchesByDate _getMatchesByDate;
  final SocketClient _socketClient;
  late final StreamSubscription<Map<String, dynamic>> _socketSub;
  DateTime _currentDate = DateTime.now();

  Future<void> _onLoadMatchesByDate(
    LoadMatchesByDate event,
    Emitter<ScoresState> emit,
  ) async {
    _currentDate = event.date;
    emit(const ScoresLoading());
    final result = await _getMatchesByDate(event.date);
    result.fold(
      (failure) => emit(ScoresError(failure.message)),
      (groups) {
        emit(ScoresLoaded(groups: groups, selectedDate: event.date));
        _subscribeToLiveMatches(groups);
      },
    );
  }

  Future<void> _onRefreshScores(
    RefreshScores event,
    Emitter<ScoresState> emit,
  ) async {
    final currentState = state;
    final date = currentState is ScoresLoaded
        ? currentState.selectedDate
        : _currentDate;
    final result = await _getMatchesByDate(date);
    result.fold(
      (failure) => emit(ScoresError(failure.message)),
      (groups) => emit(
        ScoresLoaded(
          groups: groups,
          selectedDate: date,
          favouritesOnly: currentState is ScoresLoaded
              ? currentState.favouritesOnly
              : false,
        ),
      ),
    );
  }

  void _onToggleFavourites(
    ToggleFavouritesOnly event,
    Emitter<ScoresState> emit,
  ) {
    final currentState = state;
    if (currentState is ScoresLoaded) {
      emit(
        currentState.copyWith(
          favouritesOnly: !currentState.favouritesOnly,
        ),
      );
    }
  }

  void _onLiveMatchEvent(
    LiveMatchEventReceived event,
    Emitter<ScoresState> emit,
  ) {
    final currentState = state;
    if (currentState is! ScoresLoaded) return;

    final matchId = event.event['matchId'] as String?;
    if (matchId == null) return;

    final updatedGroups = currentState.groups.map((group) {
      final updatedMatches = group.matches.map((match) {
        if (match.id != matchId) return match;
        return match.copyWith(
          homeScore: event.event['homeScoreAfter'] as int? ?? match.homeScore,
          awayScore: event.event['awayScoreAfter'] as int? ?? match.awayScore,
          minute: event.event['minute'] as int? ?? match.minute,
          status: event.event['matchStatus'] as String? ?? match.status,
        );
      }).toList();
      return LeagueGroup(
        leagueId: group.leagueId,
        leagueName: group.leagueName,
        logoUrl: group.logoUrl,
        matches: updatedMatches,
      );
    }).toList();

    emit(currentState.copyWith(groups: updatedGroups));
  }

  void _subscribeToLiveMatches(List<LeagueGroup> groups) {
    for (final group in groups) {
      for (final match in group.matches) {
        if (match.isLive) {
          _socketClient.subscribeToMatch(match.id);
        }
      }
    }
  }

  @override
  Future<void> close() {
    _socketSub.cancel();
    return super.close();
  }
}
