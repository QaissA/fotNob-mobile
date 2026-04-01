import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/scores/domain/entities/league_group.dart';
import 'package:fotmob_clone/features/standings/data/sources/standings_remote_source.dart';
import 'package:fotmob_clone/features/standings/domain/entities/standing_entry.dart';
import 'package:fotmob_clone/features/standings/domain/repositories/standings_repository.dart';

class StandingsRepositoryImpl implements StandingsRepository {
  const StandingsRepositoryImpl(this._remote);

  final StandingsRemoteSource _remote;

  @override
  Future<Either<ApiException, List<StandingEntry>>> getStandings(
    String code, {
    int? matchday,
    int? season,
    String? date,
  }) async {
    try {
      final entries = await _remote.getStandings(
        code,
        matchday: matchday,
        season: season,
        date: date,
      );
      return Right(entries);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }

  @override
  Future<Either<ApiException, List<LeagueGroup>>> getCompetitionMatches(
    String code, {
    int? matchday,
    String? status,
    String? dateFrom,
    String? dateTo,
  }) async {
    try {
      final groups = await _remote.getCompetitionMatches(
        code,
        matchday: matchday,
        status: status,
        dateFrom: dateFrom,
        dateTo: dateTo,
      );
      return Right(groups);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }
}
