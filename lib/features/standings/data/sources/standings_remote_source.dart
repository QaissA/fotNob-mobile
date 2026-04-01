import 'package:dio/dio.dart';
import 'package:fotmob_clone/core/constants/api_constants.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/core/network/dio_client.dart';
import 'package:fotmob_clone/features/scores/data/models/league_group_model.dart';
import 'package:fotmob_clone/features/standings/data/models/standing_entry_model.dart';

class StandingsRemoteSource {
  const StandingsRemoteSource(this._client);

  final DioClient _client;

  Future<List<StandingEntryModel>> getStandings(
    String code, {
    int? matchday,
    int? season,
    String? date,
  }) async {
    try {
      final response = await _client.instance.get<List<dynamic>>(
        ApiConstants.competitionStandings(code),
        queryParameters: {
          if (matchday != null) 'matchday': matchday,
          if (season != null) 'season': season,
          if (date != null) 'date': date,
        },
      );
      return (response.data ?? [])
          .map((item) => StandingEntryModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }

  Future<List<LeagueGroupModel>> getCompetitionMatches(
    String code, {
    int? matchday,
    String? status,
    String? dateFrom,
    String? dateTo,
  }) async {
    try {
      final response = await _client.instance.get<List<dynamic>>(
        ApiConstants.competitionMatches(code),
        queryParameters: {
          if (matchday != null) 'matchday': matchday,
          if (status != null) 'status': status,
          if (dateFrom != null) 'dateFrom': dateFrom,
          if (dateTo != null) 'dateTo': dateTo,
        },
      );
      return (response.data ?? [])
          .map((item) => LeagueGroupModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }
}
