import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/match_detail/domain/entities/lineup.dart';
import 'package:fotmob_clone/features/match_detail/domain/repositories/match_detail_repository.dart';

class GetMatchLineups {
  const GetMatchLineups(this._repository);

  final MatchDetailRepository _repository;

  Future<Either<ApiException, MatchLineup>> call(String matchId) =>
      _repository.getLineups(matchId);
}
