import 'package:equatable/equatable.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

class StandingEntry extends Equatable {
  const StandingEntry({
    required this.id,
    required this.position,
    required this.played,
    required this.won,
    required this.drawn,
    required this.lost,
    required this.goalsFor,
    required this.goalsAgainst,
    required this.points,
    required this.team,
    this.form,
  });

  final String id;
  final int position;
  final int played;
  final int won;
  final int drawn;
  final int lost;
  final int goalsFor;
  final int goalsAgainst;
  final int points;
  final TeamSummary team;
  final String? form;

  int get goalDifference => goalsFor - goalsAgainst;

  @override
  List<Object?> get props => [
        id,
        position,
        played,
        won,
        drawn,
        lost,
        goalsFor,
        goalsAgainst,
        points,
        team,
        form,
      ];
}
