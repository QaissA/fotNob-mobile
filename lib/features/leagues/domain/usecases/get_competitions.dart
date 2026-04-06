import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/leagues/domain/entities/competition.dart';
import 'package:fotmob_clone/features/leagues/domain/repositories/leagues_repository.dart';

class GetCompetitions {
  const GetCompetitions(this._repository);

  final LeaguesRepository _repository;

  Future<Either<ApiException, List<Competition>>> call() =>
      _repository.getCompetitions();
}
