import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/scores/domain/entities/league_group.dart';
import 'package:fotmob_clone/features/scores/domain/repositories/scores_repository.dart';

class GetMatchesByDate {
  const GetMatchesByDate(this._repository);

  final ScoresRepository _repository;

  Future<Either<ApiException, List<LeagueGroup>>> call(DateTime date) =>
      _repository.getMatchesByDate(date);
}
