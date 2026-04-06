import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';
import 'package:fotmob_clone/features/team/data/sources/team_remote_source.dart';
import 'package:fotmob_clone/features/team/domain/entities/team.dart';
import 'package:fotmob_clone/features/team/domain/repositories/team_repository.dart';

class TeamRepositoryImpl implements TeamRepository {
  const TeamRepositoryImpl(this._remote);

  final TeamRemoteSource _remote;

  @override
  Future<Either<ApiException, Team>> getTeamDetail(String id) async {
    try {
      final team = await _remote.getTeamDetail(id);
      return Right(team);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }

  @override
  Future<Either<ApiException, List<Match>>> getTeamMatches(String id) async {
    try {
      final matches = await _remote.getTeamMatches(id);
      return Right(matches);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }

  @override
  Future<Either<ApiException, List<Team>>> getTeams({
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final teams = await _remote.getTeams(limit: limit, offset: offset);
      return Right(teams);
    } on ApiException catch (e) {
      return Left(e);
    } catch (_) {
      return const Left(UnknownException());
    }
  }
}
