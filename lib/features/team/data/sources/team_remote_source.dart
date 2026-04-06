import 'package:dio/dio.dart';
import 'package:fotmob_clone/core/constants/api_constants.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/core/network/dio_client.dart';
import 'package:fotmob_clone/features/scores/data/models/match_model.dart';
import 'package:fotmob_clone/features/team/data/models/team_model.dart';
import 'package:fotmob_clone/features/team/domain/entities/team.dart';

class TeamRemoteSource {
  const TeamRemoteSource(this._client);

  final DioClient _client;

  Future<TeamModel> getTeamDetail(String id) async {
    try {
      final response = await _client.instance.get<Map<String, dynamic>>(
        ApiConstants.teamById(id),
      );
      return TeamModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }

  Future<List<MatchModel>> getTeamMatches(String id) async {
    try {
      final response = await _client.instance.get<List<dynamic>>(
        ApiConstants.teamMatches(id),
      );
      return (response.data ?? [])
          .map((item) => MatchModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }

  Future<List<Team>> getTeams({int limit = 20, int offset = 0}) async {
    try {
      final response = await _client.instance.get<List<dynamic>>(
        ApiConstants.teams,
        queryParameters: {'limit': limit, 'offset': offset},
      );
      return (response.data ?? [])
          .map((item) => TeamModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }
}
