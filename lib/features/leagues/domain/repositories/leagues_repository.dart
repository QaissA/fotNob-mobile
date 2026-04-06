import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/leagues/domain/entities/competition.dart';

abstract class LeaguesRepository {
  Future<Either<ApiException, List<Competition>>> getCompetitions();
}
