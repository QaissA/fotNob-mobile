import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/match_detail/domain/entities/lineup.dart';
import 'package:fotmob_clone/features/match_detail/domain/entities/match_detail.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

abstract interface class MatchDetailRepository {
  Future<Either<ApiException, Match>> getMatch(String matchId);
  Future<Either<ApiException, List<MatchEvent>>> getMatchEvents(String matchId);
  Future<Either<ApiException, MatchStats>> getMatchStats(String matchId);
  Future<Either<ApiException, H2HRecord>> getHeadToHead(String matchId);
  Future<Either<ApiException, MatchLineup>> getLineups(String matchId);
}
