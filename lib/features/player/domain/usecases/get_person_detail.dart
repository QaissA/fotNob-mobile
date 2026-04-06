import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/player/domain/entities/person.dart';
import 'package:fotmob_clone/features/player/domain/repositories/person_repository.dart';

class GetPersonDetail {
  const GetPersonDetail(this._repository);

  final PersonRepository _repository;

  Future<Either<ApiException, Person>> call(String id) =>
      _repository.getPersonDetail(id);
}
