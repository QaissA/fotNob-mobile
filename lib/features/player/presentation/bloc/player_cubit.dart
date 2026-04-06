import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fotmob_clone/features/player/domain/usecases/get_person_detail.dart';
import 'package:fotmob_clone/features/player/domain/usecases/get_person_matches.dart';
import 'package:fotmob_clone/features/player/presentation/bloc/player_state.dart';

class PlayerCubit extends Cubit<PlayerState> {
  PlayerCubit(this._getPersonDetail, this._getPersonMatches)
      : super(const PlayerInitial());

  final GetPersonDetail _getPersonDetail;
  final GetPersonMatches _getPersonMatches;

  Future<void> load(String id) async {
    emit(const PlayerLoading());

    final personResult = await _getPersonDetail(id);
    await personResult.fold(
      (failure) async => emit(PlayerError(failure.message)),
      (person) async {
        final matchesResult = await _getPersonMatches(id);
        emit(
          PlayerLoaded(
            person: person,
            matches: matchesResult.fold((_) => [], (m) => m),
          ),
        );
      },
    );
  }
}
