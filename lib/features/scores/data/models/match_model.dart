import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

class TeamSummaryModel extends TeamSummary {
  const TeamSummaryModel({
    required super.id,
    required super.name,
    required super.shortName,
    super.logoUrl,
  });

  factory TeamSummaryModel.fromJson(Map<String, dynamic> json) {
    return TeamSummaryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      shortName: (json['shortName'] as String?) ?? '',
      logoUrl: json['logoUrl'] as String?,
    );
  }
}

class MatchModel extends Match {
  const MatchModel({
    required super.id,
    required super.homeTeam,
    required super.awayTeam,
    required super.homeScore,
    required super.awayScore,
    required super.status,
    required super.kickoffTime,
    super.minute,
    super.venue,
    super.round,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
      id: json['id'] as String,
      homeTeam: TeamSummaryModel.fromJson(
        json['homeTeam'] as Map<String, dynamic>,
      ),
      awayTeam: TeamSummaryModel.fromJson(
        json['awayTeam'] as Map<String, dynamic>,
      ),
      homeScore: (json['homeScore'] as int?) ?? 0,
      awayScore: (json['awayScore'] as int?) ?? 0,
      status: json['status'] as String,
      kickoffTime: json['kickoffTime'] as String,
      minute: json['minute'] as int?,
      venue: json['venue'] as String?,
      round: json['round'] as String?,
    );
  }
}
