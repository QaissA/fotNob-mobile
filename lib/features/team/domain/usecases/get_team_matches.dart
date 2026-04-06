import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';
import 'package:fotmob_clone/features/team/domain/repositories/team_repository.dart';

class GetTeamMatches {
  const GetTeamMatches(this._repository);

  final TeamRepository _repository;

  Future<Either<ApiException, List<Match>>> call(String id) =>
      _repository.getTeamMatches(id);
}
