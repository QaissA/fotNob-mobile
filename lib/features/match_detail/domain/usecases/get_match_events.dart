import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/match_detail/domain/entities/match_detail.dart';
import 'package:fotmob_clone/features/match_detail/domain/repositories/match_detail_repository.dart';

class GetMatchEvents {
  const GetMatchEvents(this._repository);

  final MatchDetailRepository _repository;

  Future<Either<ApiException, List<MatchEvent>>> call(String matchId) =>
      _repository.getMatchEvents(matchId);
}
