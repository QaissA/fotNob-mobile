import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/match_detail/domain/repositories/match_detail_repository.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

class GetMatchDetail {
  const GetMatchDetail(this._repository);

  final MatchDetailRepository _repository;

  Future<Either<ApiException, Match>> call(String matchId) =>
      _repository.getMatch(matchId);
}
