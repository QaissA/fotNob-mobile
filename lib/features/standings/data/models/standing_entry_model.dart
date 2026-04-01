import 'package:fotmob_clone/features/scores/data/models/match_model.dart';
import 'package:fotmob_clone/features/standings/domain/entities/standing_entry.dart';

class StandingEntryModel extends StandingEntry {
  const StandingEntryModel({
    required super.id,
    required super.position,
    required super.played,
    required super.won,
    required super.drawn,
    required super.lost,
    required super.goalsFor,
    required super.goalsAgainst,
    required super.points,
    required super.team,
    super.form,
  });

  factory StandingEntryModel.fromJson(Map<String, dynamic> json) {
    return StandingEntryModel(
      id: json['id'] as String,
      position: json['position'] as int,
      played: json['played'] as int,
      won: json['won'] as int,
      drawn: json['drawn'] as int,
      lost: json['lost'] as int,
      goalsFor: json['goalsFor'] as int,
      goalsAgainst: json['goalsAgainst'] as int,
      points: json['points'] as int,
      team: TeamSummaryModel.fromJson(json['team'] as Map<String, dynamic>),
      form: json['form'] as String?,
    );
  }
}
