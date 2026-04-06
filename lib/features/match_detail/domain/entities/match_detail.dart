import 'package:equatable/equatable.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

class H2HRecord extends Equatable {
  const H2HRecord({
    required this.homeWins,
    required this.draws,
    required this.awayWins,
    this.recentMeetings = const [],
  });

  final int homeWins;
  final int draws;
  final int awayWins;
  final List<Match> recentMeetings;

  @override
  List<Object?> get props => [homeWins, draws, awayWins, recentMeetings];
}

class MatchEvent extends Equatable {
  const MatchEvent({
    required this.id,
    required this.matchId,
    required this.type,
    required this.minute,
    required this.teamId,
    required this.playerId,
    this.addedTime,
    this.assistPlayerId,
    this.detail,
    this.homeScoreAfter,
    this.awayScoreAfter,
  });

  final String id;
  final String matchId;
  final String type;
  final int minute;
  final int? addedTime;
  final String teamId;
  final String playerId;
  final String? assistPlayerId;
  final String? detail;
  final int? homeScoreAfter;
  final int? awayScoreAfter;

  @override
  List<Object?> get props => [
        id,
        matchId,
        type,
        minute,
        teamId,
        playerId,
      ];
}

class StatPair extends Equatable {
  const StatPair({this.home, this.away});

  final double? home;
  final double? away;

  @override
  List<Object?> get props => [home, away];
}

class MatchStats extends Equatable {
  const MatchStats({
    required this.matchId,
    required this.possession,
    required this.shots,
    required this.shotsOnTarget,
    required this.xG,
    required this.corners,
    required this.fouls,
    required this.passAccuracy,
  });

  final String matchId;
  final StatPair possession;
  final StatPair shots;
  final StatPair shotsOnTarget;
  final StatPair xG;
  final StatPair corners;
  final StatPair fouls;
  final StatPair passAccuracy;

  @override
  List<Object?> get props => [matchId];
}

class PlayerRating extends Equatable {
  const PlayerRating({
    required this.playerId,
    required this.rating,
    required this.minutes,
    this.goals = 0,
    this.assists = 0,
  });

  final String playerId;
  final double rating;
  final int minutes;
  final int goals;
  final int assists;

  @override
  List<Object?> get props => [playerId, rating];
}

class MatchDetail extends Equatable {
  const MatchDetail({
    required this.match,
    required this.events,
    this.stats,
    this.ratings = const [],
  });

  final Match match;
  final List<MatchEvent> events;
  final MatchStats? stats;
  final List<PlayerRating> ratings;

  @override
  List<Object?> get props => [match, events, stats];
}
