import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/scores/domain/entities/league_group.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

abstract interface class ScoresRepository {
  Future<Either<ApiException, List<LeagueGroup>>> getMatchesByDate(
    DateTime date,
  );

  Future<Either<ApiException, List<Match>>> getMatchesList({
    List<String>? competitions,
    List<String>? ids,
    String? dateFrom,
    String? dateTo,
    String? status,
  });
}
