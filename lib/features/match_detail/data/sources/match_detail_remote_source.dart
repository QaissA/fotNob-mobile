import 'package:dio/dio.dart';
import 'package:fotmob_clone/core/constants/api_constants.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/core/network/dio_client.dart';
import 'package:fotmob_clone/features/match_detail/domain/entities/match_detail.dart';
import 'package:fotmob_clone/features/scores/data/models/match_model.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

class MatchDetailRemoteSource {
  const MatchDetailRemoteSource(this._client);

  final DioClient _client;

  Future<Match> getMatch(String matchId) async {
    try {
      final response = await _client.instance.get<Map<String, dynamic>>(
        ApiConstants.matchById(matchId),
      );
      return MatchModel.fromJson(response.data!);
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }

  Future<List<MatchEvent>> getMatchEvents(String matchId) async {
    try {
      final response = await _client.instance.get<List<dynamic>>(
        ApiConstants.matchEvents(matchId),
      );
      return (response.data ?? [])
          .map(
            (item) => _parseEvent(item as Map<String, dynamic>),
          )
          .toList();
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }

  Future<MatchStats> getMatchStats(String matchId) async {
    try {
      final response = await _client.instance.get<Map<String, dynamic>>(
        ApiConstants.matchStats(matchId),
      );
      return _parseStats(response.data!);
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }

  MatchEvent _parseEvent(Map<String, dynamic> json) {
    return MatchEvent(
      id: json['id'] as String,
      matchId: json['matchId'] as String,
      type: json['type'] as String,
      minute: json['minute'] as int,
      addedTime: json['addedTime'] as int?,
      teamId: json['teamId'] as String,
      playerId: json['playerId'] as String,
      assistPlayerId: json['assistPlayerId'] as String?,
      detail: json['detail'] as String?,
      homeScoreAfter: json['homeScoreAfter'] as int?,
      awayScoreAfter: json['awayScoreAfter'] as int?,
    );
  }

  MatchStats _parseStats(Map<String, dynamic> json) {
    StatPair parsePair(dynamic raw) {
      if (raw == null) return const StatPair();
      final map = raw as Map<String, dynamic>;
      return StatPair(
        home: (map['home'] as num?)?.toDouble(),
        away: (map['away'] as num?)?.toDouble(),
      );
    }

    return MatchStats(
      matchId: json['matchId'] as String,
      possession: parsePair(json['possession']),
      shots: parsePair(json['shots']),
      shotsOnTarget: parsePair(json['shotsOnTarget']),
      xG: parsePair(json['xG']),
      corners: parsePair(json['corners']),
      fouls: parsePair(json['fouls']),
      passAccuracy: parsePair(json['passAccuracy']),
    );
  }
}
