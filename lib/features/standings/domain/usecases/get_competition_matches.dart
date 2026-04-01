import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/scores/domain/entities/league_group.dart';
import 'package:fotmob_clone/features/standings/domain/repositories/standings_repository.dart';

class GetCompetitionMatches {
  const GetCompetitionMatches(this._repository);

  final StandingsRepository _repository;

  Future<Either<ApiException, List<LeagueGroup>>> call(
    String code, {
    int? matchday,
    String? status,
    String? dateFrom,
    String? dateTo,
  }) =>
      _repository.getCompetitionMatches(
        code,
        matchday: matchday,
        status: status,
        dateFrom: dateFrom,
        dateTo: dateTo,
      );
}
