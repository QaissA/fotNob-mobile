import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';
import 'package:fotmob_clone/features/team/domain/entities/team.dart';

abstract interface class TeamRepository {
  Future<Either<ApiException, Team>> getTeamDetail(String id);
  Future<Either<ApiException, List<Match>>> getTeamMatches(String id);
  Future<Either<ApiException, List<Team>>> getTeams({int limit, int offset});
}
