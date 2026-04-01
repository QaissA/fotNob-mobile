import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/features/standings/domain/usecases/get_competition_matches.dart';
import 'package:fotmob_clone/features/standings/presentation/bloc/league_matches_state.dart';

class LeagueMatchesCubit extends Cubit<LeagueMatchesState> {
  LeagueMatchesCubit(this._getCompetitionMatches)
      : super(const LeagueMatchesInitial());

  final GetCompetitionMatches _getCompetitionMatches;

  Future<void> load(String code) async {
    emit(const LeagueMatchesLoading());
    final result = await _getCompetitionMatches(code);
    result.fold(
      (failure) => emit(LeagueMatchesError(failure.message)),
      (groups) => emit(LeagueMatchesLoaded(groups)),
    );
  }
}
