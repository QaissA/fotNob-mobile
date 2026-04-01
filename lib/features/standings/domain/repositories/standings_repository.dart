import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/scores/domain/entities/league_group.dart';
import 'package:fotmob_clone/features/standings/domain/entities/standing_entry.dart';

abstract interface class StandingsRepository {
  Future<Either<ApiException, List<StandingEntry>>> getStandings(
    String code, {
    int? matchday,
    int? season,
    String? date,
  });

  Future<Either<ApiException, List<LeagueGroup>>> getCompetitionMatches(
    String code, {
    int? matchday,
    String? status,
    String? dateFrom,
    String? dateTo,
  });
}
