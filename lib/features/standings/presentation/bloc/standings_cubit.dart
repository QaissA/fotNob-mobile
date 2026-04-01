import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/features/standings/domain/usecases/get_standings.dart';
import 'package:fotmob_clone/features/standings/presentation/bloc/standings_state.dart';

class StandingsCubit extends Cubit<StandingsState> {
  StandingsCubit(this._getStandings) : super(const StandingsInitial());

  final GetStandings _getStandings;

  Future<void> load(String code) async {
    emit(const StandingsLoading());
    final result = await _getStandings(code);
    result.fold(
      (failure) => emit(StandingsError(failure.message)),
      (entries) => emit(StandingsLoaded(entries)),
    );
  }
}
