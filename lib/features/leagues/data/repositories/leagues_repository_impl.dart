import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/leagues/data/sources/leagues_remote_source.dart';
import 'package:fotmob_clone/features/leagues/domain/entities/competition.dart';
import 'package:fotmob_clone/features/leagues/domain/repositories/leagues_repository.dart';

class LeaguesRepositoryImpl implements LeaguesRepository {
  const LeaguesRepositoryImpl(this._remote);

  final LeaguesRemoteSource _remote;

  @override
  Future<Either<ApiException, List<Competition>>> getCompetitions() async {
    try {
      final competitions = await _remote.getCompetitions();
      return Right(competitions);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }
}
