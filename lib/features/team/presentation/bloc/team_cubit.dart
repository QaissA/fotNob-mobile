import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/features/team/domain/usecases/get_team_detail.dart';
import 'package:fotmob_clone/features/team/domain/usecases/get_team_matches.dart';
import 'package:fotmob_clone/features/team/presentation/bloc/team_state.dart';

class TeamCubit extends Cubit<TeamState> {
  TeamCubit(this._getTeamDetail, this._getTeamMatches) : super(const TeamInitial());

  final GetTeamDetail _getTeamDetail;
  final GetTeamMatches _getTeamMatches;

  Future<void> load(String id) async {
    emit(const TeamLoading());

    final teamResult = await _getTeamDetail(id);
    await teamResult.fold(
      (failure) async => emit(TeamError(failure.message)),
      (team) async {
        final matchesResult = await _getTeamMatches(id);
        emit(
          TeamLoaded(
            team: team,
            matches: matchesResult.fold((_) => [], (m) => m),
          ),
        );
      },
    );
  }
}
