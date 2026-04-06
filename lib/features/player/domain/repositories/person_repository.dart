import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/player/domain/entities/person.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

abstract interface class PersonRepository {
  Future<Either<ApiException, Person>> getPersonDetail(String id);
  Future<Either<ApiException, List<Match>>> getPersonMatches(String id);
}
