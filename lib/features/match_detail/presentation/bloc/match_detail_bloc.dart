import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_detail.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_events.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_lineups.dart';
import 'package:fotmob_clone/features/match_detail/domain/usecases/get_match_stats.dart';
import 'package:fotmob_clone/features/match_detail/presentation/bloc/match_detail_event.dart';
import 'package:fotmob_clone/features/match_detail/presentation/bloc/match_detail_state.dart';

class MatchDetailBloc extends Bloc<MatchDetailEvent, MatchDetailState> {
  MatchDetailBloc({
    required GetMatchDetail getMatchDetail,
    required GetMatchEvents getMatchEvents,
    required GetMatchStats getMatchStats,
    required GetMatchLineups getMatchLineups,
  })  : _getMatchDetail = getMatchDetail,
        _getMatchEvents = getMatchEvents,
        _getMatchStats = getMatchStats,
        _getMatchLineups = getMatchLineups,
        super(const MatchDetailInitial()) {
    on<LoadMatchDetail>(_onLoadMatchDetail);
    on<RefreshMatchDetail>(_onRefreshMatchDetail);
  }

  final GetMatchDetail _getMatchDetail;
  final GetMatchEvents _getMatchEvents;
  final GetMatchStats _getMatchStats;
  final GetMatchLineups _getMatchLineups;
  String? _currentMatchId;

  Future<void> _onLoadMatchDetail(
    LoadMatchDetail event,
    Emitter<MatchDetailState> emit,
  ) async {
    _currentMatchId = event.matchId;
    emit(const MatchDetailLoading());
    await _fetchAll(event.matchId, emit);
  }

  Future<void> _onRefreshMatchDetail(
    RefreshMatchDetail event,
    Emitter<MatchDetailState> emit,
  ) async {
    if (_currentMatchId == null) return;
    await _fetchAll(_currentMatchId!, emit);
  }

  Future<void> _fetchAll(
    String matchId,
    Emitter<MatchDetailState> emit,
  ) async {
    final matchResult = await _getMatchDetail(matchId);
    await matchResult.fold(
      (failure) async => emit(MatchDetailError(failure.message)),
      (match) async {
        final eventsResult = await _getMatchEvents(matchId);
        final statsResult = await _getMatchStats(matchId);
        final lineupsResult = await _getMatchLineups(matchId);

        emit(
          MatchDetailLoaded(
            match: match,
            events: eventsResult.fold((_) => [], (e) => e),
            stats: statsResult.fold((_) => null, (s) => s),
            lineup: lineupsResult.fold((_) => null, (l) => l),
          ),
        );
      },
    );
  }
}
