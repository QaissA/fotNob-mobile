import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/team/domain/entities/team.dart';
import 'package:fotmob_clone/features/team/domain/repositories/team_repository.dart';

class GetTeamDetail {
  const GetTeamDetail(this._repository);

  final TeamRepository _repository;

  Future<Either<ApiException, Team>> call(String id) =>
      _repository.getTeamDetail(id);
}
