import 'package:equatable/equatable.dart';

class TeamSummary extends Equatable {
  const TeamSummary({
    required this.id,
    required this.name,
    required this.shortName,
    this.logoUrl,
  });

  final String id;
  final String name;
  final String shortName;
  final String? logoUrl;

  @override
  List<Object?> get props => [id, name, shortName, logoUrl];
}

class Match extends Equatable {
  const Match({
    required this.id,
    required this.homeTeam,
    required this.awayTeam,
    required this.homeScore,
    required this.awayScore,
    required this.status,
    required this.kickoffTime,
    this.minute,
    this.venue,
    this.round,
  });

  final String id;
  final TeamSummary homeTeam;
  final TeamSummary awayTeam;
  final int homeScore;
  final int awayScore;
  final String status;
  final String kickoffTime;
  final int? minute;
  final String? venue;
  final String? round;

  bool get isLive => status == 'LIVE' || status == 'HALFTIME';
  bool get isFinished => status == 'FINISHED';
  bool get isScheduled => !isLive && !isFinished;

  Match copyWith({
    int? homeScore,
    int? awayScore,
    String? status,
    int? minute,
  }) {
    return Match(
      id: id,
      homeTeam: homeTeam,
      awayTeam: awayTeam,
      homeScore: homeScore ?? this.homeScore,
      awayScore: awayScore ?? this.awayScore,
      status: status ?? this.status,
      kickoffTime: kickoffTime,
      minute: minute ?? this.minute,
      venue: venue,
      round: round,
    );
  }

  @override
  List<Object?> get props => [
        id,
        homeTeam,
        awayTeam,
        homeScore,
        awayScore,
        status,
        kickoffTime,
        minute,
        venue,
        round,
      ];
}
