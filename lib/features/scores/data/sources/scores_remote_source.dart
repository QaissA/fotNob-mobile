import 'package:dio/dio.dart';
import 'package:fotmob_clone/core/constants/api_constants.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/core/network/dio_client.dart';
import 'package:fotmob_clone/core/utils/date_utils.dart';
import 'package:fotmob_clone/features/scores/data/models/league_group_model.dart';
import 'package:fotmob_clone/features/scores/data/models/match_model.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

class ScoresRemoteSource {
  const ScoresRemoteSource(this._client);

  final DioClient _client;

  Future<List<LeagueGroupModel>> getMatchesByDate(DateTime date) async {
    try {
      final response = await _client.instance.get<List<dynamic>>(
        ApiConstants.matches,
        queryParameters: {'date': AppDateUtils.toApiDate(date)},
      );
      return (response.data ?? [])
          .map(
            (item) =>
                LeagueGroupModel.fromJson(item as Map<String, dynamic>),
          )
          .toList();
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }

  Future<List<Match>> getMatchesList({
    List<String>? competitions,
    List<String>? ids,
    String? dateFrom,
    String? dateTo,
    String? status,
  }) async {
    try {
      final params = <String, dynamic>{
        if (competitions != null && competitions.isNotEmpty)
          'competitions': competitions.join(','),
        if (ids != null && ids.isNotEmpty) 'ids': ids.join(','),
        if (dateFrom != null) 'dateFrom': dateFrom,
        if (dateTo != null) 'dateTo': dateTo,
        if (status != null) 'status': status,
      };
      final response = await _client.instance.get<List<dynamic>>(
        ApiConstants.matchesList,
        queryParameters: params,
      );
      return (response.data ?? [])
          .map((item) => MatchModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }
}
