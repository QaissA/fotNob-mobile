import 'package:fotmob_clone/features/scores/data/models/match_model.dart';
import 'package:fotmob_clone/features/scores/domain/entities/league_group.dart';

class LeagueGroupModel extends LeagueGroup {
  const LeagueGroupModel({
    required super.leagueId,
    required super.leagueName,
    required super.matches,
    super.logoUrl,
  });

  factory LeagueGroupModel.fromJson(Map<String, dynamic> json) {
    return LeagueGroupModel(
      leagueId: json['leagueId'] as String,
      leagueName: json['leagueName'] as String,
      logoUrl: json['logoUrl'] as String?,
      matches: (json['matches'] as List<dynamic>)
          .map((m) => MatchModel.fromJson(m as Map<String, dynamic>))
          .toList(),
    );
  }
}
