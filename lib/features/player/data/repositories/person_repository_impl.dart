import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/player/data/sources/person_remote_source.dart';
import 'package:fotmob_clone/features/player/domain/entities/person.dart';
import 'package:fotmob_clone/features/player/domain/repositories/person_repository.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

class PersonRepositoryImpl implements PersonRepository {
  const PersonRepositoryImpl(this._remote);

  final PersonRemoteSource _remote;

  @override
  Future<Either<ApiException, Person>> getPersonDetail(String id) async {
    try {
      final person = await _remote.getPersonDetail(id);
      return Right(person);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }

  @override
  Future<Either<ApiException, List<Match>>> getPersonMatches(String id) async {
    try {
      final matches = await _remote.getPersonMatches(id);
      return Right(matches);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }
}
