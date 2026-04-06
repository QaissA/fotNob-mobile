import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/team/domain/entities/team.dart';
import 'package:fotmob_clone/features/team/domain/repositories/team_repository.dart';

class GetTeams {
  const GetTeams(this._repository);

  final TeamRepository _repository;

  Future<Either<ApiException, List<Team>>> call({
    int limit = 20,
    int offset = 0,
  }) =>
      _repository.getTeams(limit: limit, offset: offset);
}
