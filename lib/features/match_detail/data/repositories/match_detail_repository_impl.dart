import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/match_detail/data/sources/match_detail_remote_source.dart';
import 'package:fotmob_clone/features/match_detail/domain/entities/lineup.dart';
import 'package:fotmob_clone/features/match_detail/domain/entities/match_detail.dart';
import 'package:fotmob_clone/features/match_detail/domain/repositories/match_detail_repository.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

class MatchDetailRepositoryImpl implements MatchDetailRepository {
  const MatchDetailRepositoryImpl(this._remote);

  final MatchDetailRemoteSource _remote;

  @override
  Future<Either<ApiException, Match>> getMatch(String matchId) async {
    try {
      final match = await _remote.getMatch(matchId);
      return Right(match);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }

  @override
  Future<Either<ApiException, List<MatchEvent>>> getMatchEvents(
    String matchId,
  ) async {
    try {
      final events = await _remote.getMatchEvents(matchId);
      return Right(events);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }

  @override
  Future<Either<ApiException, MatchStats>> getMatchStats(
    String matchId,
  ) async {
    try {
      final stats = await _remote.getMatchStats(matchId);
      return Right(stats);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }

  @override
  Future<Either<ApiException, H2HRecord>> getHeadToHead(String matchId) async {
    try {
      final h2h = await _remote.getHeadToHead(matchId);
      return Right(h2h);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }

  @override
  Future<Either<ApiException, MatchLineup>> getLineups(String matchId) async {
    try {
      final lineup = await _remote.getLineups(matchId);
      return Right(lineup);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }
}
