import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/scores/data/sources/scores_local_source.dart';
import 'package:fotmob_clone/features/scores/data/sources/scores_remote_source.dart';
import 'package:fotmob_clone/features/scores/domain/entities/league_group.dart';
import 'package:fotmob_clone/features/scores/domain/repositories/scores_repository.dart';

class ScoresRepositoryImpl implements ScoresRepository {
  const ScoresRepositoryImpl(this._remote, this._local);

  final ScoresRemoteSource _remote;
  final ScoresLocalSource _local;

  @override
  Future<Either<ApiException, List<LeagueGroup>>> getMatchesByDate(
    DateTime date,
  ) async {
    final cached = _local.getMatchesFromCache(date);
    if (cached != null) return Right(cached);

    try {
      final groups = await _remote.getMatchesByDate(date);
      await _local.cacheMatches(date, groups);
      return Right(groups);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }
}
