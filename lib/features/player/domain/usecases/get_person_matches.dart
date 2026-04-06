import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/player/domain/repositories/person_repository.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

class GetPersonMatches {
  const GetPersonMatches(this._repository);

  final PersonRepository _repository;

  Future<Either<ApiException, List<Match>>> call(String id) =>
      _repository.getPersonMatches(id);
}
