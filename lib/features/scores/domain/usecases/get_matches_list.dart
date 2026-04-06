import 'package:dartz/dartz.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';
import 'package:fotmob_clone/features/scores/domain/repositories/scores_repository.dart';

class GetMatchesList {
  const GetMatchesList(this._repository);

  final ScoresRepository _repository;

  Future<Either<ApiException, List<Match>>> call({
    List<String>? competitions,
    List<String>? ids,
    String? dateFrom,
    String? dateTo,
    String? status,
  }) =>
      _repository.getMatchesList(
        competitions: competitions,
        ids: ids,
        dateFrom: dateFrom,
        dateTo: dateTo,
        status: status,
      );
}
