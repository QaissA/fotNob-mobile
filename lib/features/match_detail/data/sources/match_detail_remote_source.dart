import 'package:dio/dio.dart';
import 'package:fotmob_clone/core/constants/api_constants.dart';
import 'package:fotmob_clone/core/network/api_exception.dart';
import 'package:fotmob_clone/core/network/dio_client.dart';
import 'package:fotmob_clone/features/match_detail/domain/entities/lineup.dart';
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

  Future<H2HRecord> getHeadToHead(String matchId) async {
    try {
      final response = await _client.instance.get<Map<String, dynamic>>(
        ApiConstants.matchHead2Head(matchId),
      );
      return _parseH2H(response.data!);
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }

  H2HRecord _parseH2H(Map<String, dynamic> json) {
    final rawMatches = json['recentMeetings'] as List<dynamic>? ?? [];
    return H2HRecord(
      homeWins: (json['homeWins'] as int?) ?? 0,
      draws: (json['draws'] as int?) ?? 0,
      awayWins: (json['awayWins'] as int?) ?? 0,
      recentMeetings: rawMatches
          .map((m) => MatchModel.fromJson(m as Map<String, dynamic>))
          .toList(),
    );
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

  Future<MatchLineup> getLineups(String matchId) async {
    try {
      final response = await _client.instance.get<Map<String, dynamic>>(
        ApiConstants.matchLineups(matchId),
      );
      return _parseLineup(matchId, response.data!);
    } on DioException catch (e) {
      throw e.error as ApiException? ?? const UnknownException();
    }
  }

  MatchLineup _parseLineup(String matchId, Map<String, dynamic> json) {
    TeamLineup parseTeam(Map<String, dynamic> teamJson) {
      List<LineupPlayer> parsePlayers(List<dynamic> raw) {
        return raw.map((p) {
          final map = p as Map<String, dynamic>;
          return LineupPlayer(
            id: map['id'] as String,
            name: map['name'] as String,
            shirtNumber: (map['shirtNumber'] as int?) ?? 0,
            position: map['position'] as String?,
            photoUrl: map['photo'] as String? ?? map['photoUrl'] as String?,
          );
        }).toList();
      }

      return TeamLineup(
        teamId: teamJson['teamId'] as String? ?? '',
        teamName: teamJson['teamName'] as String? ?? '',
        formation: teamJson['formation'] as String?,
        startingXI:
            parsePlayers(teamJson['startingXI'] as List<dynamic>? ?? []),
        substitutes:
            parsePlayers(teamJson['substitutes'] as List<dynamic>? ?? []),
      );
    }

    return MatchLineup(
      matchId: matchId,
      home: parseTeam(json['home'] as Map<String, dynamic>? ?? {}),
      away: parseTeam(json['away'] as Map<String, dynamic>? ?? {}),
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
