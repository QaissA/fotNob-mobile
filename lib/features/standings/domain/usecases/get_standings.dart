import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/standings/domain/entities/standing_entry.dart';
import 'package:fotmob_clone/features/standings/domain/repositories/standings_repository.dart';

class GetStandings {
  const GetStandings(this._repository);

  final StandingsRepository _repository;

  Future<Either<ApiException, List<StandingEntry>>> call(
    String code, {
    int? matchday,
    int? season,
    String? date,
  }) =>
      _repository.getStandings(code, matchday: matchday, season: season, date: date);
}
