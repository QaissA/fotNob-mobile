import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/features/leagues/domain/usecases/get_competitions.dart';
import 'package:fotmob_clone/features/leagues/presentation/bloc/leagues_state.dart';

class LeaguesCubit extends Cubit<LeaguesState> {
  LeaguesCubit(this._getCompetitions) : super(const LeaguesInitial());

  final GetCompetitions _getCompetitions;

  Future<void> load() async {
    emit(const LeaguesLoading());
    final result = await _getCompetitions();
    result.fold(
      (failure) => emit(LeaguesError(failure.message)),
      (competitions) => emit(LeaguesLoaded(competitions)),
    );
  }
}
