import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/scores/domain/entities/league_group.dart';

abstract interface class ScoresRepository {
  Future<Either<ApiException, List<LeagueGroup>>> getMatchesByDate(
    DateTime date,
  );
}
